-- My Recipe Book: run this entire script in Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.recipes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title text not null,
  category text,
  protein text,
  cuisine text,
  meal_type text,
  image_url text,
  tiktok_url text,
  saved_at text,
  ingredients text,
  instructions text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.recipes enable row level security;

drop policy if exists "Users can read their own recipes" on public.recipes;
create policy "Users can read their own recipes"
on public.recipes for select to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can add their own recipes" on public.recipes;
create policy "Users can add their own recipes"
on public.recipes for insert to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own recipes" on public.recipes;
create policy "Users can update their own recipes"
on public.recipes for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete their own recipes" on public.recipes;
create policy "Users can delete their own recipes"
on public.recipes for delete to authenticated
using (auth.uid() = user_id);

create unique index if not exists recipes_user_tiktok_unique
on public.recipes(user_id, tiktok_url)
where tiktok_url is not null and tiktok_url <> '';

create index if not exists recipes_user_created_idx
on public.recipes(user_id, created_at desc);
