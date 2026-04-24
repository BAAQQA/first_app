import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/league.dart';
import '../providers/football_provider.dart';
import 'net_image.dart';

class LeagueSelector extends StatelessWidget {
  const LeagueSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FootballProvider>();
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: kPopularLeagues.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final league = kPopularLeagues[i];
          final selected = provider.selectedLeague.id == league.id;
          return GestureDetector(
            onTap: () => provider.selectLeague(league),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFF388E3C)
                    : const Color(0xFF16213E),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: selected ? const Color(0xFF76FF03) : Colors.white12,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (league.badge != null)
                    NetImage(url: league.badge!, size: 20, iconSize: 16),
                  const SizedBox(width: 6),
                  Text(
                    league.name,
                    style: TextStyle(
                      color: selected ? Colors.white : Colors.white60,
                      fontSize: 12,
                      fontWeight:
                          selected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
