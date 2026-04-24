class Standing {
  final int rank;
  final String team;
  final String? teamBadge;
  final int played;
  final int won;
  final int drawn;
  final int lost;
  final int goalsFor;
  final int goalsAgainst;
  final int goalDifference;
  final int points;

  const Standing({
    required this.rank,
    required this.team,
    this.teamBadge,
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.goalDifference,
    required this.points,
  });

  factory Standing.fromJson(Map<String, dynamic> json) {
    final gf = _parseInt(json['intGoalsFor']);
    final ga = _parseInt(json['intGoalsAgainst']);
    return Standing(
      rank: _parseInt(json['intRank']),
      team: json['strTeam'] ?? '',
      teamBadge: json['strTeamBadge'],
      played: _parseInt(json['intPlayed']),
      won: _parseInt(json['intWin']),
      drawn: _parseInt(json['intDraw']),
      lost: _parseInt(json['intLoss']),
      goalsFor: gf,
      goalsAgainst: ga,
      goalDifference: gf - ga,
      points: _parseInt(json['intPoints']),
    );
  }

  static int _parseInt(dynamic v) =>
      v == null ? 0 : int.tryParse(v.toString()) ?? 0;
}
