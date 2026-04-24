import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/football_provider.dart';
import '../widgets/match_card.dart';
import '../widgets/league_selector.dart';
import '../models/match.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FootballProvider>().loadLeagueData();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 8),
        const LeagueSelector(),
        const SizedBox(height: 8),
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Recent'),
            Tab(text: 'Upcoming'),
          ],
        ),
        Expanded(
          child: Consumer<FootballProvider>(
            builder: (context, provider, _) {
              if (provider.matchState == LoadState.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (provider.matchState == LoadState.error) {
                return _ErrorView(
                  onRetry: () => provider.loadLeagueData(),
                );
              }
              return TabBarView(
                controller: _tabController,
                children: [
                  _MatchList(
                    matches: provider.recentMatches,
                    emptyMessage: 'No recent matches',
                  ),
                  _MatchList(
                    matches: provider.upcomingMatches,
                    emptyMessage: 'No upcoming matches',
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _MatchList extends StatelessWidget {
  final List<FootballMatch> matches;
  final String emptyMessage;

  const _MatchList({required this.matches, required this.emptyMessage});

  @override
  Widget build(BuildContext context) {
    if (matches.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.sports_soccer, size: 64, color: Colors.white24),
            const SizedBox(height: 12),
            Text(emptyMessage, style: const TextStyle(color: Colors.white38)),
          ],
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: () => context.read<FootballProvider>().loadLeagueData(),
      child: ListView.builder(
        itemCount: matches.length,
        itemBuilder: (context, i) => MatchCard(match: matches[i]),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.wifi_off, size: 64, color: Colors.white24),
          const SizedBox(height: 12),
          const Text('Failed to load matches', style: TextStyle(color: Colors.white54)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
