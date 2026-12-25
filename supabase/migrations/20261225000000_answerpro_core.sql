-- AnswerPro core: one business per owner, and every chat or phone conversation it handles.
-- Only the AnswerPro server (service role, in the CashCow API) touches these; RLS is on with no policies.

create table if not exists public.ap_businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null unique references auth.users(id) on delete cascade,
  name text not null default '',
  professions text[] not null default '{}',
  hours text not null default '',
  services text not null default '',
  prices text not null default '',
  area text not null default '',
  booking_link text not null default '',
  notes text not null default '',
  greeting text not null default '',
  owner_phone text not null default '',
  owner_email text not null default '',
  phone_number text unique,
  call_on_urgent boolean not null default true,
  transfer_urgent boolean not null default false,
  color text not null default '#2563eb',
  plan text not null default 'trial',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.ap_conversations (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.ap_businesses(id) on delete cascade,
  channel text not null check (channel in ('chat', 'phone')),
  session_key text not null,
  caller_name text not null default '',
  caller_phone text not null default '',
  caller_email text not null default '',
  need text not null default '',
  urgent boolean not null default false,
  status text not null default 'open' check (status in ('open', 'new', 'done')),
  messages jsonb not null default '[]'::jsonb,
  notified boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (business_id, session_key)
);
create index if not exists ap_conversations_business on public.ap_conversations (business_id, created_at desc);
create index if not exists ap_conversations_unsent on public.ap_conversations (updated_at) where notified = false;

alter table public.ap_businesses enable row level security;
alter table public.ap_conversations enable row level security;
