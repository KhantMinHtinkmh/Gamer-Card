insert into storage.buckets (id, name, public)
values ('clips', 'clips', true);

create policy clips_public_read
  on storage.objects
  for select
  to anon, authenticated
  using (bucket_id = 'clips');

update public.player_clips
set video_path = 'https://rqfemxbfverdmvshuxbb.supabase.co/storage/v1/object/public/clips/' || regexp_replace(video_path, '^.*/', '')
where video_path not like 'https://%';
