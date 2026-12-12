-- Gamer Card public schema from project rqfemxbfverdmvshuxbb.
-- Snapshot: 2026-12-12 20:08 Asia/Rangoon (2026-12-12T13:38:47Z).

create table public.player_profiles (
  id bigint generated always as identity primary key,
  slug text not null unique,
  display_name text not null,
  player_id text not null,
  rank_label text not null,
  headline text not null,
  bio text not null,
  avatar_path text not null,
  featured_hero_slug text not null,
  wins integer not null check (wins >= 0),
  win_rate numeric(5,2) not null check (win_rate >= 0 and win_rate <= 100),
  rank_place integer not null,
  created_at timestamptz not null default now()
);

create table public.player_heroes (
  id bigint generated always as identity primary key,
  profile_id bigint not null references public.player_profiles (id) on delete cascade,
  slug text not null,
  name text not null,
  role text not null,
  image_path text not null,
  sort_order integer not null default 0,
  unique (profile_id, slug)
);

create index player_heroes_profile_sort_idx
  on public.player_heroes (profile_id, sort_order);

create table public.player_clips (
  id bigint generated always as identity primary key,
  profile_id bigint not null references public.player_profiles (id) on delete cascade,
  slug text not null,
  title text not null,
  video_path text not null,
  sort_order integer not null default 0,
  unique (profile_id, slug)
);

create index player_clips_profile_sort_idx
  on public.player_clips (profile_id, sort_order);

alter table public.player_profiles enable row level security;
alter table public.player_heroes enable row level security;
alter table public.player_clips enable row level security;

create policy player_profiles_public_read
  on public.player_profiles
  for select
  to anon, authenticated
  using (true);

create policy player_heroes_public_read
  on public.player_heroes
  for select
  to anon, authenticated
  using (true);

create policy player_clips_public_read
  on public.player_clips
  for select
  to anon, authenticated
  using (true);

grant select on public.player_profiles to anon, authenticated;
grant select on public.player_heroes to anon, authenticated;
grant select on public.player_clips to anon, authenticated;
revoke insert, update, delete on public.player_profiles from anon, authenticated;
revoke insert, update, delete on public.player_heroes from anon, authenticated;
revoke insert, update, delete on public.player_clips from anon, authenticated;

insert into storage.buckets (id, name, public)
values ('clips', 'clips', true)
on conflict (id) do nothing;

create policy clips_public_read
  on storage.objects
  for select
  to anon, authenticated
  using (bucket_id = 'clips');
