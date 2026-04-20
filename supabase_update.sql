-- ================================
-- 1. FIX USERS TABLE
-- ================================

-- Remove NOT NULL from email (safe)
alter table public.users
alter column email drop not null;

-- Ensure role column exists (if missing)
do $$
begin
  if not exists (
    select 1 from information_schema.columns
    where table_name='users' and column_name='role'
  ) then
    alter table public.users add column role user_role default 'student';
  end if;
end$$;

-- Ensure full_name column exists
do $$
begin
  if not exists (
    select 1 from information_schema.columns
    where table_name='users' and column_name='full_name'
  ) then
    alter table public.users add column full_name text;
  end if;
end$$;

-- ================================
-- 2. FIX RLS POLICIES
-- ================================

-- Enable RLS (safe if already enabled)
alter table public.users enable row level security;

-- Drop old conflicting policies (if any)
drop policy if exists "Allow insert for new users" on public.users;
drop policy if exists "Users can insert their own data" on public.users;

-- Create correct INSERT policy
create policy "Allow insert for new users"
on public.users
for insert
with check (true);

-- Optional: SELECT policy (recommended)
drop policy if exists "Users can view own data" on public.users;

create policy "Users can view own data"
on public.users
for select
using (auth.uid() = id);

-- ================================
-- 3. FIX TRIGGER FUNCTION
-- ================================

create or replace function public.handle_new_user()
returns trigger as $$
declare
    final_role user_role;
begin
    final_role := coalesce(
        nullif(new.raw_user_meta_data->>'role', '')::user_role,
        'student'
    );

    insert into public.users (id, email, role, full_name)
    values (
        new.id,
        new.email,
        final_role,
        coalesce(new.raw_user_meta_data->>'full_name', '')
    )
    on conflict do nothing;

    return new;
end;
$$ language plpgsql
security definer
set search_path = public;

-- ================================
-- 4. RECREATE TRIGGER (SAFE)
-- ================================

drop trigger if exists on_auth_user_created on auth.users;

create trigger on_auth_user_created
after insert on auth.users
for each row
execute procedure public.handle_new_user();

-- ================================
-- 5. DEBUG (OPTIONAL)
-- ================================

-- You can temporarily enable logs inside function if needed:
-- raise log 'User created: %', new.email;
