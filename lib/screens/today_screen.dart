import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/football_provider.dart';
import '../widgets/match_card.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FootballProvider>().loadTodayMatches();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FootballProvider>(
      builder: (context, provider, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  const Icon(Icons.today, color: Colors.white54, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    DateFormat('EEEE, MMMM d').format(DateTime.now()),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  if (provider.todayMatches.isNotEmpty)
                    Text(
                      '${provider.todayMatches.length} matches',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
            Expanded(child: _buildBody(provider)),
          ],
        );
      },
    );
  }

  Widget _buildBody(FootballProvider provider) {
    if (provider.matchState == LoadState.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.matchState == LoadState.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: Colors.white24),
            const SizedBox(height: 12),
            const Text("Can't reach server",
                style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () =>
                  context.read<FootballProvider>().loadTodayMatches(),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (provider.todayMatches.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.sports_soccer, size: 80, color: Colors.white12),
            const SizedBox(height: 16),
            const Text(
              'No matches today',
              style: TextStyle(color: Colors.white38, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'Check the Leagues tab for recent\nand upcoming fixtures',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white24, fontSize: 13),
            ),
          ],
        ),
      );
    }

    final live = provider.todayMatches.where((m) => m.isLive).toList();
    final rest = provider.todayMatches.where((m) => !m.isLive).toList();
    final sorted = [...live, ...rest];

    return RefreshIndicator(
      onRefresh: () => context.read<FootballProvider>().loadTodayMatches(),
      child: ListView.builder(
        itemCount: sorted.length,
        itemBuilder: (context, i) => MatchCard(match: sorted[i]),
      ),
    );
  }
}
