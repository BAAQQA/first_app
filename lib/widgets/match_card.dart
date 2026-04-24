import 'package:flutter/material.dart';
import '../models/match.dart';
import '../theme/app_theme.dart';
import 'net_image.dart';

class MatchCard extends StatelessWidget {
  final FootballMatch match;

  const MatchCard({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _LeagueRow(match: match),
            const SizedBox(height: 12),
            _ScoreRow(match: match),
            if (match.venue != null) ...[
              const SizedBox(height: 8),
              Text(
                match.venue!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white38,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LeagueRow extends StatelessWidget {
  final FootballMatch match;
  const _LeagueRow({required this.match});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (match.status) {
      case 'LIVE':
        statusColor = AppTheme.liveColor;
        break;
      case 'FT':
        statusColor = AppTheme.ftColor;
        break;
      default:
        statusColor = AppTheme.nsColor;
    }

    return Row(
      children: [
        if (match.leagueBadge != null)
          NetImage(url: match.leagueBadge!, size: 18),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            match.league,
            style: const TextStyle(color: Colors.white54, fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (match.round != null)
          Text(
            'R${match.round}',
            style: const TextStyle(color: Colors.white38, fontSize: 11),
          ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: statusColor.withValues(alpha: 0.5)),
          ),
          child: Text(
            match.status == 'LIVE' ? '● LIVE' : match.status,
            style: TextStyle(
              color: statusColor,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

class _ScoreRow extends StatelessWidget {
  final FootballMatch match;
  const _ScoreRow({required this.match});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _TeamWidget(name: match.homeTeam, badge: match.homeTeamBadge, align: CrossAxisAlignment.start)),
        _ScoreWidget(match: match),
        Expanded(child: _TeamWidget(name: match.awayTeam, badge: match.awayTeamBadge, align: CrossAxisAlignment.end)),
      ],
    );
  }
}

class _TeamWidget extends StatelessWidget {
  final String name;
  final String? badge;
  final CrossAxisAlignment align;

  const _TeamWidget({required this.name, this.badge, required this.align});

  @override
  Widget build(BuildContext context) {
    final children = [
      if (badge != null)
        NetImage(url: badge!, size: 40)
      else
        const Icon(Icons.sports_soccer, size: 40, color: Colors.white24),
      const SizedBox(height: 6),
      Text(
        name,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        textAlign: align == CrossAxisAlignment.start ? TextAlign.left : TextAlign.right,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ];

    return Column(
      crossAxisAlignment: align,
      children: children,
    );
  }
}

class _ScoreWidget extends StatelessWidget {
  final FootballMatch match;
  const _ScoreWidget({required this.match});

  @override
  Widget build(BuildContext context) {
    if (match.homeScore != null && match.awayScore != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text(
          '${match.homeScore}  –  ${match.awayScore}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          Text(
            match.time ?? '--:--',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            match.date,
            style: const TextStyle(color: Colors.white38, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
