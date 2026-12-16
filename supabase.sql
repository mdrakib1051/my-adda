create table public.reports (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  reporter text, reported text,
  messages text check (length(messages) < 10000)
);
alter table public.reports enable row level security;
create policy "anyone can report" on public.reports for insert to anon with check (true);
grant insert on public.reports to anon;
