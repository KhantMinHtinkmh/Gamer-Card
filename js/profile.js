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

  if (profile.display_name) document.title = `${profile.display_name} — Player Portfolio`;
}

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
