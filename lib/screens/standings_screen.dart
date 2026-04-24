import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/football_provider.dart';
import '../widgets/league_selector.dart';
import '../widgets/net_image.dart';
import '../models/standing.dart';

class StandingsScreen extends StatefulWidget {
  const StandingsScreen({super.key});

  @override
  State<StandingsScreen> createState() => _StandingsScreenState();
}

class _StandingsScreenState extends State<StandingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FootballProvider>().loadStandings();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 8),
        const LeagueSelector(),
        const SizedBox(height: 8),
        Expanded(
          child: Consumer<FootballProvider>(
            builder: (context, provider, _) {
              if (provider.standingState == LoadState.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (provider.standingState == LoadState.error ||
                  provider.standings.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.table_chart,
                          size: 64, color: Colors.white24),
                      const SizedBox(height: 12),
                      const Text('Standings not available',
                          style: TextStyle(color: Colors.white38)),
                      const SizedBox(height: 8),
                      const Text(
                        'Try a different league or season',
                        style: TextStyle(color: Colors.white24, fontSize: 12),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () =>
                            provider.loadStandings(),
                        icon: const Icon(Icons.refresh),
                        label: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              return _StandingsTable(standings: provider.standings);
            },
          ),
        ),
      ],
    );
  }
}

class _StandingsTable extends StatelessWidget {
  final List<Standing> standings;
  const _StandingsTable({required this.standings});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TableHeader(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => context.read<FootballProvider>().loadStandings(),
            child: ListView.builder(
              itemCount: standings.length,
              itemBuilder: (context, i) =>
                  _StandingRow(standing: standings[i], index: i),
            ),
          ),
        ),
      ],
    );
  }
}

class _TableHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0D1117),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: const Row(
        children: [
          SizedBox(width: 28, child: Text('#', style: _hStyle)),
          SizedBox(width: 32),
          Expanded(child: Text('Team', style: _hStyle)),
          SizedBox(width: 28, child: Text('P', style: _hStyle, textAlign: TextAlign.center)),
          SizedBox(width: 28, child: Text('W', style: _hStyle, textAlign: TextAlign.center)),
          SizedBox(width: 28, child: Text('D', style: _hStyle, textAlign: TextAlign.center)),
          SizedBox(width: 28, child: Text('L', style: _hStyle, textAlign: TextAlign.center)),
          SizedBox(width: 36, child: Text('GD', style: _hStyle, textAlign: TextAlign.center)),
          SizedBox(width: 36, child: Text('Pts', style: _hStyle, textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  static const _hStyle = TextStyle(
    color: Colors.white38,
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );
}

class _StandingRow extends StatelessWidget {
  final Standing standing;
  final int index;
  const _StandingRow({required this.standing, required this.index});

  Color _rankColor(int rank) {
    if (rank <= 4) return const Color(0xFF1565C0);
    if (rank <= 6) return const Color(0xFFE65100);
    if (rank >= 18) return const Color(0xFFB71C1C);
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    final isEven = index % 2 == 0;
    return Container(
      color: isEven
          ? Colors.white.withValues(alpha: 0.02)
          : Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: _rankColor(standing.rank),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 20,
            child: Text(
              '${standing.rank}',
              style: const TextStyle(color: Colors.white60, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 8),
          if (standing.teamBadge != null)
            NetImage(url: standing.teamBadge!, size: 24)
          else
            const Icon(Icons.sports_soccer, size: 24, color: Colors.white24),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              standing.team,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          _Cell('${standing.played}'),
          _Cell('${standing.won}'),
          _Cell('${standing.drawn}'),
          _Cell('${standing.lost}'),
          _Cell(
            standing.goalDifference >= 0
                ? '+${standing.goalDifference}'
                : '${standing.goalDifference}',
            color: standing.goalDifference > 0
                ? Colors.greenAccent
                : standing.goalDifference < 0
                    ? Colors.redAccent
                    : Colors.white60,
            width: 36,
          ),
          _Cell(
            '${standing.points}',
            bold: true,
            color: Colors.white,
            width: 36,
          ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  final String text;
  final bool bold;
  final Color? color;
  final double width;

  const _Cell(this.text,
      {this.bold = false, this.color, this.width = 28});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: color ?? Colors.white60,
          fontSize: 13,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
