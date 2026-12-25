-- AnswerPro booking: open hours per business, and the appointments booked by chat, phone, the booking page or the owner.
alter table public.ap_businesses add column if not exists booking_on boolean not null default false;
alter table public.ap_businesses add column if not exists appt_minutes integer not null default 60 check (appt_minutes between 10 and 480);
alter table public.ap_businesses add column if not exists availability jsonb not null default '{"mon":["09:00","17:00"],"tue":["09:00","17:00"],"wed":["09:00","17:00"],"thu":["09:00","17:00"],"fri":["09:00","17:00"]}'::jsonb;
alter table public.ap_businesses add column if not exists timezone text not null default 'America/Chicago';
alter table public.ap_businesses add column if not exists book_days_ahead integer not null default 14 check (book_days_ahead between 1 and 90);
alter table public.ap_businesses add column if not exists calendar_token text not null default replace(gen_random_uuid()::text, '-', '');

create table if not exists public.ap_appointments (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.ap_businesses(id) on delete cascade,
  conversation_id uuid references public.ap_conversations(id) on delete set null,
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  customer_name text not null default '',
  customer_phone text not null default '',
  customer_email text not null default '',
  service text not null default '',
  notes text not null default '',
  source text not null default 'owner' check (source in ('chat', 'phone', 'page', 'owner')),
  status text not null default 'booked' check (status in ('booked', 'cancelled')),
  created_at timestamptz not null default now()
);
create index if not exists ap_appointments_business_start on public.ap_appointments (business_id, starts_at);
alter table public.ap_appointments enable row level security;
