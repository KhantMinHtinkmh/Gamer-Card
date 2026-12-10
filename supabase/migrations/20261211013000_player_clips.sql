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

alter table public.player_clips enable row level security;

create policy player_clips_public_read
  on public.player_clips
  for select
  to anon, authenticated
  using (true);

grant select on public.player_clips to anon, authenticated;
revoke insert, update, delete on public.player_clips from anon, authenticated;

insert into public.player_clips (profile_id, slug, title, video_path, sort_order)
select profile.id, clip.slug, clip.title, clip.video_path, clip.sort_order
from public.player_profiles as profile
cross join (
  values
    ('clip-020629', '02:06:29', 'clips/video_2026-12-11_02-06-29.mp4', 1),
    ('clip-020633', '02:06:33', 'clips/video_2026-12-11_02-06-33.mp4', 2),
    ('clip-020638', '02:06:38', 'clips/video_2026-12-11_02-06-38.mp4', 3),
    ('clip-020644', '02:06:44', 'clips/video_2026-12-11_02-06-44.mp4', 4)
) as clip(slug, title, video_path, sort_order)
where profile.slug = 'khant-min-htin';
