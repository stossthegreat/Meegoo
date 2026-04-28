import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/meego_mark.dart';
import '../widgets/page_chrome.dart';
import '../widgets/soft_card.dart';
import 'legal_screen.dart';
import 'paywall_screen.dart';
import 'settings_screen.dart';

/// Profile = the "you" tab. Greeting + streak + course progress + account
/// links + legal. Streak lives here so the bottom nav stays at 3 tabs and
/// the achievement state isn't fighting for attention with the lessons.
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final t = Theme.of(context).textTheme;
    final course = state.selectedCourse;
    final completedInCourse = course.lessons
        .where((l) => state.completedLessons.contains(l.id))
        .length;
    final totalLessons = course.lessons.length;
    final progress =
        totalLessons == 0 ? 0.0 : completedInCourse / totalLessons;

    return PageChrome(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          _GreetingHero(name: state.learnerName),
          const SizedBox(height: 28),
          _BigStreak(streak: state.streak),
          const SizedBox(height: 14),
          _StatRow(
            minutes: state.minutesCompleted,
            lessons: completedInCourse,
            sessions: state.sessionDates.length,
          ),
          const SizedBox(height: 22),
          _SectionLabel(label: 'LAST 12 WEEKS'),
          const SizedBox(height: 12),
          _Heatmap(sessionDates: state.sessionDates),
          const SizedBox(height: 28),
          _SectionLabel(label: '${course.name.toUpperCase()} PROGRESS'),
          const SizedBox(height: 12),
          _ProgressBar(value: progress),
          const SizedBox(height: 8),
          Text(
            '$completedInCourse of $totalLessons lessons · '
            '${(progress * 100).round()}% of the way to fluent',
            style: t.bodySmall,
          ),
          const SizedBox(height: 28),
          _SectionLabel(label: 'ACCOUNT'),
          SoftCard(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                _LinkRow(
                  icon: Icons.tune_rounded,
                  label: 'Settings',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const SettingsScreen(),
                    ),
                  ),
                ),
                const Divider(),
                _LinkRow(
                  icon: state.isPro
                      ? Icons.workspace_premium
                      : Icons.workspace_premium_outlined,
                  label: state.isPro ? 'meego Pro · Active' : 'Unlock meego Pro',
                  trailing: state.isPro ? null : 'Try free',
                  accent: !state.isPro,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      fullscreenDialog: true,
                      builder: (_) => const PaywallScreen(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _SectionLabel(label: 'LEGAL'),
          SoftCard(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                _LinkRow(
                  icon: Icons.gavel_outlined,
                  label: 'Terms of Service',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const LegalScreen.terms(),
                    ),
                  ),
                ),
                const Divider(),
                _LinkRow(
                  icon: Icons.lock_outline_rounded,
                  label: 'Privacy Policy',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const LegalScreen.privacy(),
                    ),
                  ),
                ),
                const Divider(),
                _LinkRow(
                  icon: Icons.info_outline_rounded,
                  label: 'About meego',
                  trailing: 'v1.0',
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Center(
            child: Text(
              'For the people who tried apps and never spoke a word.',
              textAlign: TextAlign.center,
              style: t.bodySmall?.copyWith(
                color: AppColors.faint,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GreetingHero extends StatelessWidget {
  const _GreetingHero({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final firstName = name.isEmpty ? 'friend' : name.split(' ').first;
    return Row(
      children: [
        const MeegoMark(size: 56, expressive: true),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(firstName,
                  style: t.displaySmall?.copyWith(height: 1.0),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 4),
              Text('Day-by-day, you\'re building a voice in Spanish.',
                  style: t.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 0),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.mute,
              fontSize: 11,
              letterSpacing: 1.2,
            ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
    this.accent = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final String? trailing;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(icon,
                size: 20,
                color: accent ? AppColors.accent : AppColors.inkSoft),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: t.titleMedium?.copyWith(
                    color: accent ? AppColors.accentDeep : AppColors.ink,
                  )),
            ),
            if (trailing != null) ...[
              Text(trailing!,
                  style: t.bodyMedium?.copyWith(color: AppColors.mute)),
              const SizedBox(width: 6),
            ],
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 12, color: AppColors.faint),
          ],
        ),
      ),
    );
  }
}

class _BigStreak extends StatelessWidget {
  const _BigStreak({required this.streak});
  final int streak;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final lit = streak > 0;
    return SoftCard(
      padding: const EdgeInsets.all(22),
      borderColor: lit ? AppColors.accent : AppColors.hairline,
      color: lit ? AppColors.accentSoft : AppColors.canvas,
      child: Row(
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            size: 50,
            color: lit ? AppColors.accent : AppColors.faint,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$streak',
                    style: t.displayLarge?.copyWith(
                      fontSize: 56,
                      height: 1,
                      color: lit ? AppColors.accentDeep : AppColors.ink,
                    )),
                const SizedBox(height: 2),
                Text(
                  streak == 0
                      ? 'No streak yet — show up today'
                      : streak == 1
                          ? 'day in a row'
                          : 'days in a row',
                  style: t.bodyMedium?.copyWith(
                    color: lit ? AppColors.accentDeep : AppColors.mute,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.minutes,
    required this.lessons,
    required this.sessions,
  });
  final int minutes;
  final int lessons;
  final int sessions;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _StatCell(value: '$minutes', label: 'MINUTES')),
        const SizedBox(width: 10),
        Expanded(child: _StatCell(value: '$lessons', label: 'LESSONS')),
        const SizedBox(width: 10),
        Expanded(child: _StatCell(value: '$sessions', label: 'SESSIONS')),
      ],
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value,
              style: t.headlineLarge?.copyWith(height: 1, fontSize: 26)),
          const SizedBox(height: 4),
          Text(label,
              style: t.labelMedium?.copyWith(
                color: AppColors.mute,
                fontSize: 10,
              )),
        ],
      ),
    );
  }
}

class _Heatmap extends StatelessWidget {
  const _Heatmap({required this.sessionDates});
  final Set<String> sessionDates;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final start = today.subtract(const Duration(days: 83));
    final cols = <List<DateTime>>[];
    DateTime cursor = start;
    while (cursor.isBefore(today.add(const Duration(days: 1)))) {
      final week = <DateTime>[];
      for (int i = 0; i < 7; i++) {
        if (cursor.isAfter(today)) break;
        week.add(cursor);
        cursor = cursor.add(const Duration(days: 1));
      }
      cols.add(week);
    }

    String key(DateTime d) =>
        '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

    return LayoutBuilder(
      builder: (context, c) {
        final cellSize = ((c.maxWidth - 11 * 4) / 12).floorToDouble();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: cols.map((week) {
            return Column(
              children: List.generate(7, (i) {
                if (i >= week.length) {
                  return SizedBox(width: cellSize, height: cellSize + 4);
                }
                final d = week[i];
                final filled = sessionDates.contains(key(d));
                final isToday = key(d) == key(today);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Container(
                    width: cellSize,
                    height: cellSize,
                    decoration: BoxDecoration(
                      color: filled ? AppColors.accent : AppColors.hairline,
                      borderRadius: BorderRadius.circular(3),
                      border: isToday
                          ? Border.all(color: AppColors.ink, width: 1)
                          : null,
                    ),
                  ),
                );
              }),
            );
          }).toList(),
        );
      },
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.value});
  final double value;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: LinearProgressIndicator(
        value: value,
        minHeight: 8,
        backgroundColor: AppColors.hairline,
        valueColor: const AlwaysStoppedAnimation(AppColors.ink),
      ),
    );
  }
}
