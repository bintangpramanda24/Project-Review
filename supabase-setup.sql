-- Panel Trial ME — Supabase setup. Run once in Supabase → SQL Editor → New query → Run.

create table if not exists public.projects (
  id bigint generated always as identity primary key,
  name text not null,
  parts jsonb not null default '[]'::jsonb,
  colors jsonb not null default '{}'::jsonb,
  ts bigint,
  release_target text,
  release_date text,
  release_status text,
  release_note text
);

create table if not exists public.trials (
  id bigint generated always as identity primary key,
  ts bigint,
  trial_at bigint,
  project text,
  by_name text,
  stage text,
  method text,
  pos text,
  mc text,
  qty integer default 0,
  ng integer default 0,
  color text,
  res text,
  params jsonb default '{}'::jsonb,
  cat text,
  issue text,
  act text,
  photos jsonb default '[]'::jsonb,
  trial_no integer default 1,
  machine_photos jsonb default '{}'::jsonb,
  paint_color text default ''
);
create index if not exists trials_project_idx on public.trials (project);
create index if not exists trials_trial_at_idx on public.trials (trial_at desc);

create table if not exists public.sections (
  id bigint generated always as identity primary key,
  project text not null,
  stage text not null,
  section text not null,
  rows jsonb not null default '[]'::jsonb,
  ts bigint,
  unique (project, stage, section)
);

-- Access rules (same open access as the original app: anyone who has the URL + key can read/write)
alter table public.projects enable row level security;
alter table public.trials   enable row level security;
alter table public.sections enable row level security;
drop policy if exists "anon all projects" on public.projects;
drop policy if exists "anon all trials"   on public.trials;
drop policy if exists "anon all sections" on public.sections;
create policy "anon all projects" on public.projects for all to anon using (true) with check (true);
create policy "anon all trials"   on public.trials   for all to anon using (true) with check (true);
create policy "anon all sections" on public.sections for all to anon using (true) with check (true);

-- Storage bucket for photos / videos
insert into storage.buckets (id, name, public) values ('trial-photos', 'trial-photos', true)
on conflict (id) do update set public = true;
drop policy if exists "anon read trial-photos"   on storage.objects;
drop policy if exists "anon upload trial-photos" on storage.objects;
create policy "anon read trial-photos"   on storage.objects for select to anon using (bucket_id = 'trial-photos');
create policy "anon upload trial-photos" on storage.objects for insert to anon with check (bucket_id = 'trial-photos');
