class League {
  final String id;
  final String name;
  final String? badge;
  final String country;

  const League({
    required this.id,
    required this.name,
    this.badge,
    required this.country,
  });
}

const List<League> kPopularLeagues = [
  League(id: '4328', name: 'Premier League', country: 'England',
      badge: 'https://www.thesportsdb.com/images/media/league/badge/i6o0kh1549879062.png'),
  League(id: '4335', name: 'La Liga', country: 'Spain',
      badge: 'https://www.thesportsdb.com/images/media/league/badge/7onmyv1534768460.png'),
  League(id: '4331', name: 'Bundesliga', country: 'Germany',
      badge: 'https://www.thesportsdb.com/images/media/league/badge/0j55yv1534764846.png'),
  League(id: '4332', name: 'Serie A', country: 'Italy',
      badge: 'https://www.thesportsdb.com/images/media/league/badge/wrwsyt1534768460.png'),
  League(id: '4334', name: 'Ligue 1', country: 'France',
      badge: 'https://www.thesportsdb.com/images/media/league/badge/96wjdr1534768460.png'),
  League(id: '4480', name: 'Champions League', country: 'Europe',
      badge: 'https://www.thesportsdb.com/images/media/league/badge/qqfmre1549879019.png'),
];
