import 'package:flutter/foundation.dart';
import '../models/match.dart';
import '../models/standing.dart';
import '../models/league.dart';
import '../services/api_service.dart';

enum LoadState { idle, loading, loaded, error }

class FootballProvider extends ChangeNotifier {
  final _api = ApiService();

  League _selectedLeague = kPopularLeagues.first;
  League get selectedLeague => _selectedLeague;

  List<FootballMatch> _todayMatches = [];
  List<FootballMatch> get todayMatches => _todayMatches;

  List<FootballMatch> _recentMatches = [];
  List<FootballMatch> get recentMatches => _recentMatches;

  List<FootballMatch> _upcomingMatches = [];
  List<FootballMatch> get upcomingMatches => _upcomingMatches;

  List<Standing> _standings = [];
  List<Standing> get standings => _standings;

  LoadState _matchState = LoadState.idle;
  LoadState get matchState => _matchState;

  LoadState _standingState = LoadState.idle;
  LoadState get standingState => _standingState;

  String? _error;
  String? get error => _error;

  int _tabIndex = 0;
  int get tabIndex => _tabIndex;

  void setTab(int index) {
    _tabIndex = index;
    notifyListeners();
  }

  void selectLeague(League league) {
    _selectedLeague = league;
    notifyListeners();
    loadLeagueData();
  }

  Future<void> loadTodayMatches() async {
    _matchState = LoadState.loading;
    _error = null;
    notifyListeners();
    try {
      final now = DateTime.now();
      final date =
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      _todayMatches = await _api.fetchMatchesByDate(date);
      _matchState = LoadState.loaded;
    } catch (e) {
      _error = e.toString();
      _matchState = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> loadLeagueData() async {
    _matchState = LoadState.loading;
    _error = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        _api.fetchRecentMatchesByLeague(_selectedLeague.id),
        _api.fetchUpcomingMatchesByLeague(_selectedLeague.id),
      ]);
      _recentMatches = results[0];
      _upcomingMatches = results[1];
      _matchState = LoadState.loaded;
    } catch (e) {
      _error = e.toString();
      _matchState = LoadState.error;
    }
    notifyListeners();
  }

  Future<void> loadStandings({String season = '2024-2025'}) async {
    _standingState = LoadState.loading;
    notifyListeners();
    try {
      _standings = await _api.fetchStandings(_selectedLeague.id, season);
      _standingState = LoadState.loaded;
    } catch (e) {
      _standingState = LoadState.error;
    }
    notifyListeners();
  }
}
