class FootballMatch {
  final String id;
  final String homeTeam;
  final String awayTeam;
  final String? homeScore;
  final String? awayScore;
  final String? homeTeamBadge;
  final String? awayTeamBadge;
  final String date;
  final String? time;
  final String league;
  final String? leagueBadge;
  final String status;
  final String? venue;
  final String? season;
  final String? round;

  const FootballMatch({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
    this.homeTeamBadge,
    this.awayTeamBadge,
    required this.date,
    this.time,
    required this.league,
    this.leagueBadge,
    required this.status,
    this.venue,
    this.season,
    this.round,
  });

  factory FootballMatch.fromJson(Map<String, dynamic> json) {
    final intHomeScore = json['intHomeScore'];
    final intAwayScore = json['intAwayScore'];
    final hasScore = intHomeScore != null &&
        intAwayScore != null &&
        intHomeScore.toString().isNotEmpty &&
        intAwayScore.toString().isNotEmpty;

    return FootballMatch(
      id: json['idEvent']?.toString() ?? '',
      homeTeam: json['strHomeTeam'] ?? '',
      awayTeam: json['strAwayTeam'] ?? '',
      homeScore: hasScore ? intHomeScore.toString() : null,
      awayScore: hasScore ? intAwayScore.toString() : null,
      homeTeamBadge: json['strHomeTeamBadge'],
      awayTeamBadge: json['strAwayTeamBadge'],
      date: json['dateEvent'] ?? '',
      time: json['strTime'],
      league: json['strLeague'] ?? '',
      leagueBadge: json['strLeagueBadge'],
      status: _resolveStatus(json),
      venue: json['strVenue'],
      season: json['strSeason'],
      round: json['intRound']?.toString(),
    );
  }

  static String _resolveStatus(Map<String, dynamic> json) {
    final progress = json['strProgress'];
    final status = json['strStatus'];
    final home = json['intHomeScore'];
    final away = json['intAwayScore'];

    if (progress != null && progress.toString().isNotEmpty) return 'LIVE';
    if (status == 'Match Finished') return 'FT';
    if (home != null && away != null) return 'FT';
    return 'NS';
  }

  bool get isLive => status == 'LIVE';
  bool get isFinished => status == 'FT';
  bool get isScheduled => status == 'NS';
}
