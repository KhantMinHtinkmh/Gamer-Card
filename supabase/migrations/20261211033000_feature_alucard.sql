update public.player_profiles
set featured_hero_slug = 'alucard'
where slug = 'khant-min-htin';

update public.player_heroes
set
  slug = 'alucard',
  name = 'Alucard',
  role = 'Fighter',
  image_path = 'assets/hero-alucard.png'
where slug = 'vex';
