update public.player_profiles
set featured_hero_slug = 'vex'
where slug = 'khant-min-htin';

update public.player_heroes
set
  slug = 'vex',
  name = 'Vex',
  role = 'Assassin',
  image_path = 'assets/hero-vex.png'
where slug = 'alucard';
