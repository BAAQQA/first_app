import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/match.dart';
import '../models/standing.dart';

class ApiService {
  static const _base = 'https://www.thesportsdb.com/api/v1/json/3';

  Future<List<FootballMatch>> fetchMatchesByDate(String date) async {
    final url = Uri.parse('$_base/eventsday.php?d=$date&s=Soccer');
    final response = await http.get(url);
    if (response.statusCode != 200) throw Exception('Failed to load matches');
    final data = jsonDecode(response.body);
    final events = data['events'];
    if (events == null) return [];
    return (events as List)
        .map((e) => FootballMatch.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<FootballMatch>> fetchRecentMatchesByLeague(String leagueId) async {
    final url = Uri.parse('$_base/eventspastleague.php?id=$leagueId');
    final response = await http.get(url);
    if (response.statusCode != 200) throw Exception('Failed to load matches');
    final data = jsonDecode(response.body);
    final events = data['events'];
    if (events == null) return [];
    return (events as List)
        .map((e) => FootballMatch.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<FootballMatch>> fetchUpcomingMatchesByLeague(String leagueId) async {
    final url = Uri.parse('$_base/eventsnextleague.php?id=$leagueId');
    final response = await http.get(url);
    if (response.statusCode != 200) throw Exception('Failed to load matches');
    final data = jsonDecode(response.body);
    final events = data['events'];
    if (events == null) return [];
    return (events as List)
        .map((e) => FootballMatch.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<Standing>> fetchStandings(String leagueId, String season) async {
    final url = Uri.parse('$_base/lookuptable.php?l=$leagueId&s=$season');
    final response = await http.get(url);
    if (response.statusCode != 200) throw Exception('Failed to load standings');
    final data = jsonDecode(response.body);
    final table = data['table'];
    if (table == null) return [];
    return (table as List)
        .map((e) => Standing.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
