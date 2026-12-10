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

alter table public.player_profiles enable row level security;
alter table public.player_heroes enable row level security;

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

grant select on public.player_profiles to anon, authenticated;
grant select on public.player_heroes to anon, authenticated;
revoke insert, update, delete on public.player_profiles from anon, authenticated;
revoke insert, update, delete on public.player_heroes from anon, authenticated;

with profile as (
  insert into public.player_profiles (
    slug,
    display_name,
    player_id,
    rank_label,
    headline,
    bio,
    avatar_path,
    featured_hero_slug,
    wins,
    win_rate,
    rank_place
  ) values (
    'khant-min-htin',
    'Khant Min Htin',
    '7741',
    'Elite',
    'Lane control',
    'Short hero pool. Fast rotations. A win rate that holds when the lobby speeds up.',
    'assets/avatar-kairo.jpg',
    'vex',
    248,
    67.00,
    18
  )
  returning id
)
insert into public.player_heroes (profile_id, slug, name, role, image_path, sort_order)
select profile.id, hero.slug, hero.name, hero.role, hero.image_path, hero.sort_order
from profile
cross join (
  values
    ('lyra', 'Lyra', 'Mage', 'assets/hero-lyra.jpg', 1),
    ('vex', 'Vex', 'Assassin', 'assets/hero-vex.jpg', 2),
    ('orin', 'Orin', 'Marksman', 'assets/hero-orin.jpg', 3)
) as hero(slug, name, role, image_path, sort_order);
