-- Current rows from project rqfemxbfverdmvshuxbb.
-- Snapshot: 2026-12-12 20:08 Asia/Rangoon (2026-12-12T13:38:47Z).
-- Run schema.sql first. Identity columns are GENERATED ALWAYS, so these
-- inserts override the sequence and then move it past the restored ids.

insert into public.player_profiles (
  id,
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
  rank_place,
  created_at
) overriding system value
values (
  1,
  'khant-min-htin',
  'Khant Min Htin',
  '00007741',
  'Elite',
  'Lane control',
  'Short hero pool. Fast rotations. A win rate that holds when the lobby speeds up.',
  'assets/avatar-kairo.jpg',
  'alucard',
  248,
  67.00,
  18,
  '2026-12-10T19:40:08.367746+00:00'
);

insert into public.player_heroes (
  id,
  profile_id,
  slug,
  name,
  role,
  image_path,
  sort_order
) overriding system value
values
  (1, 1, 'lyra', 'Lyra', 'Mage', 'assets/hero-lyra.jpg', 1),
  (2, 1, 'alucard', 'Alucard', 'Fighter', 'assets/hero-alucard.png', 2),
  (3, 1, 'orin', 'Orin', 'Marksman', 'assets/hero-orin.jpg', 3);

insert into public.player_clips (
  id,
  profile_id,
  slug,
  title,
  video_path,
  sort_order
) overriding system value
values
  (
    1,
    1,
    'clip-020629',
    '02:06:29',
    'https://rqfemxbfverdmvshuxbb.supabase.co/storage/v1/object/public/clips/video_2026-12-11_02-06-29.mp4',
    1
  ),
  (
    2,
    1,
    'clip-020633',
    '02:06:33',
    'https://rqfemxbfverdmvshuxbb.supabase.co/storage/v1/object/public/clips/video_2026-12-11_02-06-33.mp4',
    2
  ),
  (
    3,
    1,
    'clip-020638',
    '02:06:38',
    'https://rqfemxbfverdmvshuxbb.supabase.co/storage/v1/object/public/clips/video_2026-12-11_02-06-38.mp4',
    3
  ),
  (
    4,
    1,
    'clip-020644',
    '02:06:44',
    'https://rqfemxbfverdmvshuxbb.supabase.co/storage/v1/object/public/clips/video_2026-12-11_02-06-44.mp4',
    4
  );

select setval(pg_get_serial_sequence('public.player_profiles', 'id'), (select max(id) from public.player_profiles));
select setval(pg_get_serial_sequence('public.player_heroes', 'id'), (select max(id) from public.player_heroes));
select setval(pg_get_serial_sequence('public.player_clips', 'id'), (select max(id) from public.player_clips));
