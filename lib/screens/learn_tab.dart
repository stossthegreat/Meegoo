import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/level_chip.dart';
import '../widgets/lesson_dropdown.dart';
import '../widgets/meego_mark.dart';
import '../widgets/page_chrome.dart';

/// Learn tab — minimal by design. Two stacked dropdowns at the top
/// (level → lesson), Meego dancing in the middle, a tiny status line
/// above the FAB. The voice FAB lives in the home shell so it floats
/// over every tab; this screen leaves room for it.
///
/// No card grid, no progress bars, no transcript. The lesson surface is
/// audio-only — the user opens the dropdown to pick a lesson, hits the
/// FAB to start, and Marco does the rest.
class LearnTab extends StatelessWidget {
  const LearnTab({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final course = state.selectedCourse;
    final tier = _tierForLevel(state.level);
    final tierLessons =
        course.lessons.where((l) => l.tier == tier).toList();
    final t = Theme.of(context).textTheme;

    final current = _resolveCurrentLesson(state, tierLessons);
    final done = current != null && state.completedLessons.contains(current.id);

    return PageChrome(
      scrollable: false,
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 160),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 4),
          // Level dropdown (full-width chip variant).
          const _LevelDropdown(),
          const SizedBox(height: 10),
          // Lesson dropdown — same width, stacked under it.
          LessonDropdown(tier: tier, lessons: tierLessons),
          // Spacer with the dancing parrot — the visual centre.
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const MeegoMarkAnimated(size: 156),
                  const SizedBox(height: 24),
                  if (current != null) ...[
                    Text(
                      done
                          ? 'Want to run lesson ${current.number} again?'
                          : 'Ready when you are.',
                      style: t.titleMedium?.copyWith(color: AppColors.ink),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tap the bar below to speak with Marco.',
                      style: t.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ] else ...[
                    Text(
                      '${tier.label} lessons are being recorded.',
                      style: t.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Switch to a different level for now.',
                      style: t.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

CourseTier _tierForLevel(LearnerLevel level) => switch (level) {
      LearnerLevel.beginner => CourseTier.foundation,
      LearnerLevel.intermediate => CourseTier.advanced,
      LearnerLevel.advanced => CourseTier.mastery,
    };

Lesson? _resolveCurrentLesson(AppState state, List<Lesson> tierLessons) {
  if (tierLessons.isEmpty) return null;
  final stored = state.currentLessonId;
  if (stored != null) {
    final hit = tierLessons.where((l) => l.id == stored).toList();
    if (hit.isNotEmpty) return hit.first;
  }
  return tierLessons.firstWhere(
    (l) => !state.completedLessons.contains(l.id),
    orElse: () => tierLessons.last,
  );
}

/// Wide version of the level chip — same picker as the chrome chip but
/// styled to match the Lesson dropdown so the two stack cleanly.
class _LevelDropdown extends StatelessWidget {
  const _LevelDropdown();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final t = Theme.of(context).textTheme;
    return Material(
      color: AppColors.canvas,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: () => openLevelSheet(context),
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.hairlineStrong, width: 1),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LEVEL',
                        style: t.labelMedium?.copyWith(
                          color: AppColors.mute,
                          fontSize: 10,
                        )),
                    const SizedBox(height: 2),
                    Text(state.level.label, style: t.titleMedium),
                  ],
                ),
              ),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  size: 22, color: AppColors.inkSoft),
            ],
          ),
        ),
      ),
    );
  }
}
