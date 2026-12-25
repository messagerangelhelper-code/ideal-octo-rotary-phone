-- AnswerPro languages: which languages each business answers in, and the language of each conversation.
alter table public.ap_businesses add column if not exists languages text[] not null default '{en}';
alter table public.ap_conversations add column if not exists language text not null default 'en';
