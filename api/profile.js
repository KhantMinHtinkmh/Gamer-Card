import { createClient } from "@supabase/supabase-js";

const profileSelect = [
  "slug",
  "display_name",
  "player_id",
  "rank_label",
  "headline",
  "bio",
  "avatar_path",
  "featured_hero_slug",
  "wins",
  "win_rate",
  "rank_place",
  "player_heroes(slug,name,role,image_path,sort_order)",
  "player_clips(slug,title,video_path,sort_order)",
].join(",");

export default async function handler(request, response) {
  if (request.method !== "GET") {
    response.setHeader("Allow", "GET");
    response.status(405).json({ error: "Method not allowed" });
    return;
  }

  const url = process.env.SUPABASE_URL;
  const key = process.env.SUPABASE_PUBLISHABLE_KEY;
  if (!url || !key) {
    response.status(503).json({ error: "Supabase is not configured" });
    return;
  }

  const supabase = createClient(url, key, {
    auth: { persistSession: false, autoRefreshToken: false },
  });

  const { data, error } = await supabase
    .from("player_profiles")
    .select(profileSelect)
    .eq("slug", "khant-min-htin")
    .order("sort_order", { foreignTable: "player_heroes", ascending: true })
    .order("sort_order", { foreignTable: "player_clips", ascending: true })
    .maybeSingle();

  if (error) {
    response.status(500).json({ error: "Could not load profile" });
    return;
  }

  if (!data) {
    response.status(404).json({ error: "Profile not found" });
    return;
  }

  response.setHeader("Cache-Control", "s-maxage=60, stale-while-revalidate=300");
  response.status(200).json(data);
}
