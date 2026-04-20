-- =====================================================
-- COLLEGE BUS TRACKING SYSTEM - UNIFIED SETUP
-- =====================================================

-- 1. EXTENSIONS
create extension if not exists "uuid-ossp";
create extension if not exists "postgis"; -- For future geo-fencing features

-- 2. ENUM TYPES
do $$ begin
    create type user_role as enum ('admin', 'driver', 'student');
exception when duplicate_object then null; end $$;

do $$ begin
    create type trip_status as enum ('not_started', 'active', 'completed');
exception when duplicate_object then null; end $$;

-- 3. TABLES

-- Users (Mirrors auth.users)
create table if not exists public.users (
    id          uuid primary key references auth.users(id) on delete cascade,
    email       text unique not null,
    role        user_role not null default 'student',
    full_name   text,
    fcm_token   text,
    is_active   boolean default true,
    created_at  timestamptz default now(),
    updated_at  timestamptz default now()
);

-- Driver Profiles
create table if not exists public.driver_profiles (
    id              uuid primary key default uuid_generate_v4(),
    user_id         uuid unique references public.users(id) on delete cascade,
    phone_number    text,
    license_number  text,
    created_at      timestamptz default now(),
    updated_at      timestamptz default now()
);

-- Buses
create table if not exists public.buses (
    id              uuid primary key default uuid_generate_v4(),
    bus_number      text unique not null,
    registration_no text unique,
    capacity        int check (capacity > 0),
    is_active       boolean default true,
    created_at      timestamptz default now(),
    updated_at      timestamptz default now()
);

-- Routes
create table if not exists public.routes (
    id          uuid primary key default uuid_generate_v4(),
    name        text unique not null,
    description text,
    is_active   boolean default true,
    created_at  timestamptz default now(),
    updated_at  timestamptz default now()
);

-- Stops
create table if not exists public.stops (
    id          uuid primary key default uuid_generate_v4(),
    route_id    uuid references public.routes(id) on delete cascade,
    latitude    double precision not null,
    longitude   double precision not null,
    stop_name   text not null,
    stop_order  int not null,
    created_at  timestamptz default now()
);

-- Student Profiles
create table if not exists public.student_profiles (
    id                  uuid primary key default uuid_generate_v4(),
    user_id             uuid unique references public.users(id) on delete cascade,
    usn_id              text unique not null,
    assigned_route_id   uuid references public.routes(id) on delete set null,
    department          text,
    created_at          timestamptz default now(),
    updated_at          timestamptz default now()
);

-- Assignments (Links Driver, Bus, and Route)
create table if not exists public.assignments (
    id              uuid primary key default uuid_generate_v4(),
    driver_id       uuid references public.users(id) on delete set null,
    bus_id          uuid references public.buses(id) on delete set null,
    route_id        uuid references public.routes(id) on delete set null,
    schedule_time   time,
    is_active       boolean default true,
    created_at      timestamptz default now(),
    updated_at      timestamptz default now()
);

-- Create a unique index to ensure a driver/bus only has ONE active assignment
create unique index if not exists idx_unique_active_assignment_driver on public.assignments (driver_id) where (is_active = true);
create unique index if not exists idx_unique_active_assignment_bus on public.assignments (bus_id) where (is_active = true);

-- Trips (Actual execution of an assignment)
create table if not exists public.trips (
    id              uuid primary key default uuid_generate_v4(),
    assignment_id   uuid references public.assignments(id) on delete cascade,
    status          trip_status default 'not_started',
    started_at      timestamptz,
    completed_at    timestamptz,
    created_at      timestamptz default now()
);

-- Live Locations
create table if not exists public.live_locations (
    id          uuid primary key default uuid_generate_v4(),
    driver_id   uuid references public.users(id) on delete cascade,
    trip_id     uuid references public.trips(id) on delete cascade,
    latitude    double precision not null,
    longitude   double precision not null,
    speed       double precision default 0,
    heading     double precision default 0,
    timestamp   timestamptz default now()
);

-- Messages & Notifications
create table if not exists public.messages (
    id              uuid primary key default uuid_generate_v4(),
    sender_id       uuid references public.users(id),
    receiver_id     uuid references public.users(id), -- Null for broadcast
    content         text not null,
    created_at      timestamptz default now()
);

-- 4. TRIGGERS & FUNCTIONS

-- Update updated_at column automatically
create or replace function handle_updated_at()
returns trigger as $$
begin
    new.updated_at = now();
    return new;
end;
$$ language plpgsql;

create trigger set_users_updated_at before update on public.users for each row execute function handle_updated_at();
create trigger set_driver_profiles_updated_at before update on public.driver_profiles for each row execute function handle_updated_at();
create trigger set_student_profiles_updated_at before update on public.student_profiles for each row execute function handle_updated_at();
create trigger set_buses_updated_at before update on public.buses for each row execute function handle_updated_at();
create trigger set_routes_updated_at before update on public.routes for each row execute function handle_updated_at();
create trigger set_assignments_updated_at before update on public.assignments for each row execute function handle_updated_at();

-- Auto-create user record on Auth Signup
create or replace function public.handle_new_user()
returns trigger as $$
declare
    final_role user_role;
begin
    -- Safely determine the role
    begin
        final_role := (new.raw_user_meta_data->>'role')::user_role;
    exception when others then
        final_role := 'student'::user_role;
    end;

    if final_role is null then
        final_role := 'student'::user_role;
    end if;

    insert into public.users (id, email, role, full_name)
    values (
        new.id,
        new.email,
        final_role,
        coalesce(new.raw_user_meta_data->>'full_name', '')
    )
    on conflict (id) do update set
        email = excluded.email,
        full_name = excluded.full_name,
        role = excluded.role;

    return new;
end;
$$ language plpgsql security definer;

create or replace trigger on_auth_user_created
    after insert on auth.users
    for each row execute function public.handle_new_user();

-- Cleanup old locations (Keep last 50 per driver)
create or replace function public.cleanup_locations()
returns trigger as $$
begin
    delete from public.live_locations
    where driver_id = new.driver_id
    and id not in (
        select id from public.live_locations
        where driver_id = new.driver_id
        order by timestamp desc
        limit 50
    );
    return new;
end;
$$ language plpgsql;

create trigger tr_cleanup_locations after insert on public.live_locations for each row execute function public.cleanup_locations();

-- Helper function for RLS
create or replace function public.get_user_role(uid uuid)
returns user_role as $$
    select role from public.users where id = uid;
$$ language sql stable security definer;

-- 5. RLS POLICIES

alter table public.users enable row level security;
alter table public.driver_profiles enable row level security;
alter table public.student_profiles enable row level security;
alter table public.buses enable row level security;
alter table public.routes enable row level security;
alter table public.stops enable row level security;
alter table public.assignments enable row level security;
alter table public.trips enable row level security;
alter table public.live_locations enable row level security;
alter table public.messages enable row level security;

-- Global Read for basic info
create policy "Everyone can view routes and stops" on public.routes for select using (true);
create policy "Everyone can view stops" on public.stops for select using (true);

-- User Profile
create policy "Users can view own profile" on public.users for select using (auth.uid() = id);
create policy "Users can update own profile" on public.users for update using (auth.uid() = id);

-- Live Locations
create policy "Drivers can insert location" on public.live_locations for insert with check (driver_id = auth.uid());
create policy "Students can view location of assigned route" on public.live_locations for select using (
    exists (
        select 1 from public.student_profiles sp
        join public.assignments a on a.route_id = sp.assigned_route_id
        where sp.user_id = auth.uid() and a.driver_id = live_locations.driver_id and a.is_active = true
    )
    or public.get_user_role(auth.uid()) = 'admin'
    or driver_id = auth.uid()
);

-- Assignments
create policy "Admin manages all assignments" on public.assignments for all using (public.get_user_role(auth.uid()) = 'admin');
create policy "Drivers view assigned routes" on public.assignments for select using (driver_id = auth.uid());

-- Messages
create policy "Users view own messages" on public.messages for select using (auth.uid() in (sender_id, receiver_id) or receiver_id is null);
create policy "Users can send messages" on public.messages for insert with check (auth.uid() = sender_id);

-- 6. REALTIME
begin;
    drop publication if exists supabase_realtime;
    create publication supabase_realtime;
    alter publication supabase_realtime add table public.live_locations, public.trips, public.messages;
commit;
