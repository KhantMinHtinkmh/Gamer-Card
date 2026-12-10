function text(selector, value) {
  const node = document.querySelector(selector);
  if (node && value != null && value !== "") node.textContent = String(value);
}

function formatRate(value) {
  const rate = Number(value);
  if (!Number.isFinite(rate)) return null;
  return `${Number.isInteger(rate) ? rate : rate.toFixed(0)}%`;
}

function applyProfile(profile) {
  const heroes = Array.isArray(profile.player_heroes)
    ? [...profile.player_heroes].sort((a, b) => a.sort_order - b.sort_order)
    : [];
  const featured = heroes.find((hero) => hero.slug === profile.featured_hero_slug) || heroes[0];

  text(".brand span", profile.display_name);
  text(".mega", profile.display_name);
  text(".who__name", profile.display_name);
  text(".who__id", profile.player_id ? `ID ${profile.player_id}` : "");
  text(".badge", profile.rank_label);
  text("#profile h2", profile.headline);
  text(".lede", profile.bio);
  text(".meter article:nth-child(1) strong", profile.wins);
  text(".meter article:nth-child(2) strong", formatRate(profile.win_rate));
  text(".meter article:nth-child(3) strong", profile.rank_place != null ? `#${profile.rank_place}` : "");

  const avatar = document.querySelector(".avatar img");
  if (avatar && profile.avatar_path) {
    avatar.src = profile.avatar_path;
    avatar.alt = `${profile.display_name}, player avatar`;
  }

  if (featured) {
    const art = document.querySelector(".feature img");
    if (art && featured.image_path) {
      art.src = featured.image_path;
      art.alt = `${featured.name}, ${featured.role}`;
    }
    text("[data-hero-name]", featured.name);
    text("[data-hero-role]", featured.role);
  }

  const cards = document.querySelectorAll(".roster li");
  heroes.forEach((hero, index) => {
    const card = cards[index];
    if (!card) return;
    const image = card.querySelector("img");
    if (image && hero.image_path) {
      image.src = hero.image_path;
      image.alt = `${hero.name}, ${hero.role}`;
    }
    textNode(card, "h3", hero.name);
    textNode(card, "p", hero.role);
  });

  const clips = Array.isArray(profile.player_clips)
    ? [...profile.player_clips].sort((a, b) => a.sort_order - b.sort_order)
    : [];
  const row = document.querySelector(".clips__row");
  if (row && clips.length) {
    row.replaceChildren(...clips.map((clip) => {
      const item = document.createElement("li");
      const button = document.createElement("button");
      button.type = "button";
      button.className = "clip";
      button.dataset.src = clip.video_path;
      const play = document.createElement("span");
      play.className = "clip__play";
      play.setAttribute("aria-hidden", "true");
      const title = document.createElement("span");
      title.className = "clip__title";
      title.textContent = clip.title;
      button.append(play, title);
      item.append(button);
      return item;
    }));
  }

  if (profile.display_name) document.title = `${profile.display_name} — Player Portfolio`;
}

function markMissing(button) {
  button.querySelector("video")?.remove();
  button.dataset.state = "missing";
  const title = button.querySelector(".clip__title");
  if (title) title.textContent = "Clip is not on the server yet";
}

async function playClip(button) {
  const src = button.dataset.src;
  if (!src || button.dataset.state === "missing") return;
  const row = button.closest(".clips__row");
  row.querySelectorAll(".clip").forEach((other) => {
    if (other === button) return;
    const otherVideo = other.querySelector("video");
    if (otherVideo) otherVideo.pause();
    if (other.dataset.state === "playing") other.dataset.state = "";
  });

  let video = button.querySelector("video");
  if (!video) {
    try {
      const check = await fetch(src, { method: "HEAD" });
      if (!check.ok) {
        markMissing(button);
        return;
      }
    } catch {
      markMissing(button);
      return;
    }
    video = document.createElement("video");
    video.controls = true;
    video.playsInline = true;
    video.preload = "metadata";
    video.setAttribute("playsinline", "");
    video.addEventListener("error", () => markMissing(button));
    button.append(video);
    video.src = src;
  }

  button.dataset.state = "playing";
  video.play().catch(() => {});
}

document.querySelector(".clips__row")?.addEventListener("click", (event) => {
  if (event.target.closest("video")) return;
  const button = event.target.closest(".clip");
  if (!button) return;
  playClip(button);
});

function textNode(root, selector, value) {
  const node = root.querySelector(selector);
  if (node && value) node.textContent = value;
}

async function loadProfile() {
  try {
    const response = await fetch("/api/profile");
    if (!response.ok) return;
    applyProfile(await response.json());
  } catch {
    // The page already shows the same profile, so a failed fetch leaves it in place.
  }
}

loadProfile();
