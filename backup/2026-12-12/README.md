# Gamer Card database backup

Snapshot of the `gamer-card` Supabase project (`rqfemxbfverdmvshuxbb`) taken at 8:08 PM Asia/Rangoon on 12 December 2026.

| Table | Rows |
| --- | --- |
| `player_profiles` | 1 |
| `player_heroes` | 3 |
| `player_clips` | 4 |

`auth.users` was empty. No passwords, session tokens, or API keys are in this backup.

`schema.sql` recreates the tables, policies, grants, and the public `clips` bucket. `data.sql` restores the rows as they were at snapshot time, including the later edits (player id `00007741`, featured hero `alucard`). Run `schema.sql`, then `data.sql`, on an empty project.

The four clip videos stay in the `clips` storage bucket. Their names and sizes are listed in `storage-objects.json`. The files are about 75 MB together, so they are not in this repository. The clip rows store the current public URLs, which point at this project.
