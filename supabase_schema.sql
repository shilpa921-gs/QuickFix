-- Run this once in your Open-Source Supabase SQL Editor
create table if not exists public.service_items (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  category text not null check (category in ('Plumbing', 'Carpentry', 'Electrical', 'Appliances')),
  base_price integer not null default 149,
  source_file text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

create table if not exists public.bookings (
  id uuid default gen_random_uuid() primary key,
  booking_code text unique not null,
  customer_name text not null,
  phone text not null,
  society text not null,
  category text not null,
  issue_title text not null,
  notes text,
  slot text not null,
  estimated_price integer not null default 149,
  status text not null default 'ASSIGNED' check (status in ('ASSIGNED', 'ON_THE_WAY', 'COMPLETED', 'CANCELLED')),
  technician_name text not null default 'Ramesh Patel (Verified)',
  technician_otp text not null,
  rating integer check (rating >= 1 and rating <= 5),
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable Row Level Security with open MVP policies (tighten with Auth in Phase 2)
alter table public.service_items enable row level security;
alter table public.bookings enable row level security;

create policy "Allow public read service_items" on public.service_items for select using (true);
create policy "Allow public insert service_items" on public.service_items for insert with check (true);
create policy "Allow public delete service_items" on public.service_items for delete using (true);

create policy "Allow public read bookings" on public.bookings for select using (true);
create policy "Allow public insert bookings" on public.bookings for insert with check (true);
create policy "Allow public update bookings" on public.bookings for update using (true);

-- Seed Initial Bopal (WAPA) Rate Card
insert into public.service_items (title, category, base_price) values
  ('Leaking Tap / Washer Fix', 'Plumbing', 149),
  ('Jet Spray / Flush Valve Repair', 'Plumbing', 199),
  ('Cupboard Hinge / Door Latch Fix', 'Carpentry', 199),
  ('Curtain Rod / Wall Shelf Drilling', 'Carpentry', 249),
  ('Switchboard / Socket Replacement', 'Electrical', 149),
  ('Ceiling Fan Regulator / Capacitor', 'Electrical', 179),
  ('RO Water Purifier Filter Service', 'Appliances', 249),
  ('Microwave / Geyser Minor Checkup', 'Appliances', 249);
