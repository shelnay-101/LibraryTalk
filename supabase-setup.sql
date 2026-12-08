-- Run once in Supabase → SQL Editor → New query → Run

-- 1) Table for the list of issues
create table if not exists public.issues (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  issue text,
  file_path text not null,
  created_at timestamptz not null default now()
);
alter table public.issues enable row level security;

create policy "Anyone can read issues" on public.issues
  for select to anon, authenticated using (true);
create policy "Staff can add issues" on public.issues
  for insert to authenticated with check (true);
create policy "Staff can delete issues" on public.issues
  for delete to authenticated using (true);

-- 2) Public storage bucket for the PDF files
insert into storage.buckets (id, name, public)
values ('issues', 'issues', true)
on conflict (id) do nothing;

create policy "Staff can upload PDFs" on storage.objects
  for insert to authenticated with check (bucket_id = 'issues');
create policy "Staff can delete PDFs" on storage.objects
  for delete to authenticated using (bucket_id = 'issues');
