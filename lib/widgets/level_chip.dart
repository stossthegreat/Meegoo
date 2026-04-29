import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/tokens.dart';

/// Top-left of every page. Single chip showing the learner's current level
/// with a tiny chevron — taps open a bottom-sheet picker.
class LevelChip extends StatelessWidget {
  const LevelChip({super.key});

  @override
  Widget build(BuildContext context) {
    final level = context.watch<AppState>().level;
    return Material(
      color: AppColors.canvas,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        onTap: () => _open(context),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 7, 8, 7),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.hairlineStrong),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _dotColor(level),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                level.label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.ink,
                      fontSize: 13,
                      letterSpacing: -0.1,
                    ),
              ),
              const SizedBox(width: 2),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  size: 18, color: AppColors.inkSoft),
            ],
          ),
        ),
      ),
    );
  }

  Color _dotColor(LearnerLevel l) => switch (l) {
        LearnerLevel.beginner => AppColors.accent,
        LearnerLevel.intermediate => AppColors.ink,
        LearnerLevel.advanced => AppColors.accentDeep,
      };

  void _open(BuildContext context) => openLevelSheet(context);
}

/// Public entry point so screens outside the chip (the Learn tab's wide
/// level dropdown, for instance) can open the same picker without
/// duplicating the sheet definition.
void openLevelSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppRadius.xl),
      ),
    ),
    builder: (_) => const _LevelSheet(),
  );
}

class _LevelSheet extends StatelessWidget {
  const _LevelSheet();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final t = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.hairlineStrong,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Where are you?', style: t.headlineLarge),
            const SizedBox(height: 6),
            Text(
              'Honest is faster than ambitious. Your teacher will scale up '
              'as you do.',
              style: t.bodyMedium,
            ),
            const SizedBox(height: 22),
            ..._kLevelOptions.map((opt) {
              final selected = opt.level == state.level;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _LevelTile(
                  option: opt,
                  selected: selected,
                  onTap: () async {
                    await context.read<AppState>().setLevel(opt.level);
                    if (!context.mounted) return;
                    Navigator.of(context).pop();
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _LevelOption {
  const _LevelOption(this.level, this.summary);
  final LearnerLevel level;
  final String summary;
}

const List<_LevelOption> _kLevelOptions = [
  _LevelOption(
    LearnerLevel.beginner,
    "Never spoken a word. Start from minute one — cognates, the smallest "
        "verbs, real sentences inside thirty minutes.",
  ),
  _LevelOption(
    LearnerLevel.intermediate,
    "Survive a coffee order, lose a phone call. We'll skip the warm-up and "
        "rebuild the spine of the language properly.",
  ),
  _LevelOption(
    LearnerLevel.advanced,
    "Fluent enough to bluff. Your teacher will hunt for the holes — "
        "subjunctive, idioms, the things textbooks skip.",
  ),
];

class _LevelTile extends StatelessWidget {
  const _LevelTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });
  final _LevelOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Material(
      color: AppColors.canvas,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            border: Border.all(
              color: selected ? AppColors.ink : AppColors.hairline,
              width: selected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 22,
                height: 22,
                margin: const EdgeInsets.only(top: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? AppColors.accent : AppColors.faint,
                    width: 2,
                  ),
                  color:
                      selected ? AppColors.accent : Colors.transparent,
                ),
                child: selected
                    ? const Icon(Icons.check_rounded,
                        color: Colors.white, size: 14)
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(option.level.label, style: t.titleLarge),
                    const SizedBox(height: 4),
                    Text(option.summary, style: t.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
