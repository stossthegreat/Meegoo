import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';

/// A wide dropdown chip that shows the currently-selected lesson in the
/// active tier. Tapping opens a bottom-sheet picker listing every lesson
/// in the tier with completion status. Selecting a lesson updates the
/// shared current-lesson state on [AppState].
class LessonDropdown extends StatelessWidget {
  const LessonDropdown({
    super.key,
    required this.tier,
    required this.lessons,
  });

  final CourseTier tier;
  final List<Lesson> lessons;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final t = Theme.of(context).textTheme;
    final current = _resolveCurrent(state, lessons);

    if (lessons.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.hairline),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Text('${tier.label} — coming soon', style: t.titleMedium),
      );
    }

    return Material(
      color: AppColors.canvas,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: () => _open(context, current),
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
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: state.completedLessons.contains(current.id)
                      ? AppColors.ink
                      : AppColors.canvas,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: state.completedLessons.contains(current.id)
                        ? AppColors.ink
                        : AppColors.hairlineStrong,
                  ),
                ),
                child: Text(
                  '${current.number}',
                  style: t.labelLarge?.copyWith(
                    fontSize: 12,
                    color: state.completedLessons.contains(current.id)
                        ? Colors.white
                        : AppColors.inkSoft,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LESSON ${current.number}',
                        style: t.labelMedium?.copyWith(
                          color: AppColors.mute,
                          fontSize: 10,
                        )),
                    const SizedBox(height: 2),
                    Text(
                      current.title,
                      style: t.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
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

  Lesson _resolveCurrent(AppState state, List<Lesson> all) {
    final stored = state.currentLessonId;
    if (stored != null) {
      final hit = all.where((l) => l.id == stored).toList();
      if (hit.isNotEmpty) return hit.first;
    }
    final next = all.firstWhere(
      (l) => !state.completedLessons.contains(l.id),
      orElse: () => all.first,
    );
    return next;
  }

  void _open(BuildContext context, Lesson current) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.canvas,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
      builder: (_) => _LessonSheet(
        tier: tier,
        lessons: lessons,
        currentId: current.id,
      ),
    );
  }
}

class _LessonSheet extends StatelessWidget {
  const _LessonSheet({
    required this.tier,
    required this.lessons,
    required this.currentId,
  });

  final CourseTier tier;
  final List<Lesson> lessons;
  final String currentId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final t = Theme.of(context).textTheme;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.78,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 14),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.hairlineStrong,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${tier.label.toUpperCase()} · '
                            '${lessons.length} LESSONS',
                            style: t.labelMedium?.copyWith(
                              color: AppColors.mute,
                              fontSize: 11,
                              letterSpacing: 1.2,
                            )),
                        const SizedBox(height: 4),
                        Text('Pick a lesson', style: t.headlineLarge),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                itemCount: lessons.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) {
                  final l = lessons[i];
                  final done = state.completedLessons.contains(l.id);
                  final selected = l.id == currentId;
                  return _LessonRow(
                    lesson: l,
                    done: done,
                    selected: selected,
                    onTap: () async {
                      await context.read<AppState>().setCurrentLesson(l.id);
                      if (!context.mounted) return;
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({
    required this.lesson,
    required this.done,
    required this.selected,
    required this.onTap,
  });
  final Lesson lesson;
  final bool done;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final isLive = lesson.beats.isEmpty;
    return Material(
      color: AppColors.canvas,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
          decoration: BoxDecoration(
            border: Border.all(
              color: selected ? AppColors.ink : AppColors.hairline,
              width: selected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: done ? AppColors.ink : AppColors.canvas,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: done ? AppColors.ink : AppColors.hairlineStrong,
                  ),
                ),
                child: done
                    ? const Icon(Icons.check_rounded,
                        size: 16, color: Colors.white)
                    : Text(
                        '${lesson.number}',
                        style: t.labelLarge?.copyWith(
                          fontSize: 12,
                          color: AppColors.inkSoft,
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(lesson.title,
                              style: t.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ),
                        if (isLive) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              borderRadius:
                                  BorderRadius.circular(AppRadius.pill),
                            ),
                            child: Text('LIVE',
                                style: t.labelMedium?.copyWith(
                                  color: Colors.white,
                                  fontSize: 9,
                                  letterSpacing: 0.6,
                                )),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text('${lesson.minutes} min',
                        style: t.bodySmall),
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
