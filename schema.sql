-- Esquema inicial orientativo para Supabase. Revisar y aplicar junto con políticas RLS antes de producción.
create table if not exists public.visit_requests (
  id uuid primary key default gen_random_uuid(),
  guest_name text not null,
  visit_date date not null,
  visit_time time not null,
  party_size text not null,
  companions text,
  note text,
  status text not null default 'pending' check (status in ('pending','accepted','rejected')),
  created_at timestamptz not null default now()
);

alter table public.visit_requests enable row level security;
-- No se incluyen políticas públicas deliberadamente: deben definirse según el flujo final.
-- Nunca expongas una clave service_role en el frontend.
