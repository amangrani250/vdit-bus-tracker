-- =====================================================
-- DUMMY DATA FOR COLLEGE BUS TRACKER
-- =====================================================

-- 1. INSERT SAMPLE BUSES
INSERT INTO public.buses (bus_number, registration_no, capacity)
VALUES 
    ('B-01', 'KA-01-F-1234', 40),
    ('B-02', 'KA-01-F-5678', 35),
    ('B-03', 'KA-01-F-9012', 50)
ON CONFLICT (bus_number) DO NOTHING;

-- 2. INSERT SAMPLE ROUTES
INSERT INTO public.routes (name, description)
VALUES 
    ('Route 101 - City Center', 'From Railway Station to Campus via Majestic'),
    ('Route 102 - North Campus', 'From Hebbal to Campus via Ring Road'),
    ('Route 103 - South Campus', 'From Banashankari to Campus via Jayanagar')
ON CONFLICT DO NOTHING;

-- 3. INSERT SAMPLE STOPS (Mapping to the first 3 routes)
DO $$
DECLARE
    r1_id uuid;
    r2_id uuid;
    r3_id uuid;
BEGIN
    SELECT id INTO r1_id FROM public.routes WHERE name = 'Route 101 - City Center' LIMIT 1;
    SELECT id INTO r2_id FROM public.routes WHERE name = 'Route 102 - North Campus' LIMIT 1;
    SELECT id INTO r3_id FROM public.routes WHERE name = 'Route 103 - South Campus' LIMIT 1;

    -- Route 101 Stops
    INSERT INTO public.stops (route_id, stop_name, stop_order, latitude, longitude) VALUES
        (r1_id, 'Railway Station', 1, 12.9784, 77.5694),
        (r1_id, 'Majestic Metro', 2, 12.9733, 77.5714),
        (r1_id, 'M.G. Road', 3, 12.9750, 77.6080),
        (r1_id, 'Main Campus', 4, 12.9716, 77.5946);

    -- Route 102 Stops
    INSERT INTO public.stops (route_id, stop_name, stop_order, latitude, longitude) VALUES
        (r2_id, 'Hebbal Flyover', 1, 13.0354, 77.5975),
        (r2_id, 'Manyata Tech Park', 2, 13.0451, 77.6200),
        (r2_id, 'RT Nagar', 3, 13.0234, 77.5910),
        (r2_id, 'Main Campus', 4, 12.9716, 77.5946);

    -- Route 103 Stops
    INSERT INTO public.stops (route_id, stop_name, stop_order, latitude, longitude) VALUES
        (r3_id, 'Banashankari', 1, 12.9152, 77.5736),
        (r3_id, 'Jayanagar 4th Block', 2, 12.9288, 77.5833),
        (r3_id, 'Forum Mall', 3, 12.9345, 77.6110),
        (r3_id, 'Main Campus', 4, 12.9716, 77.5946);
END $$;

-- 4. NOTE FOR ASSIGNMENTS
-- Assignments require UUIDs from public.users (Drivers).
-- Since drivers are created via Auth, you should run the following
-- AFTER you have created at least one driver account in the app:
/*
INSERT INTO public.assignments (driver_id, bus_id, route_id, schedule_time, is_active)
SELECT 
    (SELECT id FROM public.users WHERE role = 'driver' LIMIT 1),
    (SELECT id FROM public.buses WHERE bus_number = 'B-01' LIMIT 1),
    (SELECT id FROM public.routes WHERE name = 'Route 101 - City Center' LIMIT 1),
    '08:30:00',
    true;
*/

RAISE NOTICE 'Dummy data for Buses, Routes, and Stops inserted successfully.';
