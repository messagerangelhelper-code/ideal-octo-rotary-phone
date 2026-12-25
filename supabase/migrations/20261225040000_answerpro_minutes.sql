-- AnswerPro call minutes: how long each phone conversation lasted, to count against the plan's monthly minutes.
alter table public.ap_conversations add column if not exists seconds integer not null default 0;
create index if not exists ap_conversations_phone_month on public.ap_conversations (business_id, created_at) where channel = 'phone';
