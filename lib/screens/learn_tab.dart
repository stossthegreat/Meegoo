import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/courses.dart';
import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/page_chrome.dart';
import '../widgets/primary_button.dart';
import '../widgets/soft_card.dart';
import 'lesson_player_screen.dart';

class LearnTab extends StatelessWidget {
  const LearnTab({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final course = state.selectedCourse;
    final completed = state.completedLessons;
    final t = Theme.of(context).textTheme;

    final tier = _tierForLevel(state.level);
    final tierLessons =
        course.lessons.where((l) => l.tier == tier).toList();
    final hasNextLesson = tierLessons.isNotEmpty;
    final tierCompleted =
        tierLessons.where((l) => completed.contains(l.id)).length;
    final nextLesson = hasNextLesson
        ? tierLessons.firstWhere(
            (l) => !completed.contains(l.id),
            orElse: () => tierLessons.last,
          )
        : null;

    return PageChrome(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          _GreetingBlock(name: state.learnerName),
          const SizedBox(height: 18),
          _CourseHeader(course: course, tier: tier),
          const SizedBox(height: 22),
          if (hasNextLesson && nextLesson != null)
            _ContinueCard(
              lesson: nextLesson,
              done: completed.contains(nextLesson.id),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => LessonPlayerScreen(lesson: nextLesson),
                ),
              ),
            )
          else
            _ComingSoonCard(course: course),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${tier.label} lessons', style: t.titleLarge),
              Text('$tierCompleted / ${tierLessons.length}',
                  style: t.bodySmall),
            ],
          ),
          const SizedBox(height: 12),
          ...tierLessons.map((l) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _LessonRow(
                  lesson: l,
                  done: completed.contains(l.id),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => LessonPlayerScreen(lesson: l),
                    ),
                  ),
                ),
              )),
          if (tierLessons.isEmpty) _ComingSoonCard(course: course),
          const SizedBox(height: 18),
          _CourseSwitcher(currentCode: course.code),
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

class _GreetingBlock extends StatelessWidget {
  const _GreetingBlock({required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final hour = DateTime.now().hour;
    final greet = hour < 5
        ? 'Late night,'
        : hour < 12
            ? 'Good morning,'
            : hour < 18
                ? 'Good afternoon,'
                : 'Good evening,';
    final firstName = name.isEmpty ? 'friend' : name.split(' ').first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(greet, style: t.bodyLarge?.copyWith(color: AppColors.mute)),
        const SizedBox(height: 2),
        Text('$firstName.', style: t.displaySmall),
      ],
    );
  }
}

class _CourseHeader extends StatelessWidget {
  const _CourseHeader({required this.course, required this.tier});
  final LanguageCourse course;
  final CourseTier tier;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(course.flagEmoji, style: const TextStyle(fontSize: 26)),
            const SizedBox(width: 10),
            Text(course.name, style: t.titleLarge),
            const SizedBox(width: 8),
            Text('·', style: t.bodyMedium?.copyWith(color: AppColors.faint)),
            const SizedBox(width: 8),
            Text(tier.label,
                style: t.bodyMedium?.copyWith(color: AppColors.mute)),
          ],
        ),
        const SizedBox(height: 4),
        Text(tier.blurb, style: t.bodySmall),
      ],
    );
  }
}

class _ContinueCard extends StatelessWidget {
  const _ContinueCard({
    required this.lesson,
    required this.done,
    required this.onPressed,
  });
  final Lesson lesson;
  final bool done;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      padding: const EdgeInsets.all(24),
      borderColor: AppColors.ink,
      onTap: onPressed,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TagPill(
                label: done ? 'REVISIT' : 'CONTINUE',
                icon: done ? Icons.replay_rounded : Icons.play_arrow_rounded,
                accent: !done,
              ),
              const SizedBox(width: 8),
              TagPill(label: '${lesson.minutes} MIN'),
            ],
          ),
          const SizedBox(height: 22),
          Text('Lesson ${lesson.number}',
              style: t.labelMedium?.copyWith(color: AppColors.mute)),
          const SizedBox(height: 6),
          Text(lesson.title, style: t.headlineLarge),
          const SizedBox(height: 8),
          Text(lesson.subtitle, style: t.bodyMedium),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  label: done ? 'Practise again' : 'Begin lesson',
                  icon: Icons.mic_none_rounded,
                  onPressed: onPressed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({
    required this.lesson,
    required this.done,
    required this.onTap,
  });
  final Lesson lesson;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final isLive = lesson.beats.isEmpty;
    return SoftCard(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
      child: Row(
        children: [
          _LessonNumber(number: lesson.number, done: done),
          const SizedBox(width: 14),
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
                      const TagPill(
                        label: 'LIVE',
                        icon: Icons.graphic_eq_rounded,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  isLive
                      ? '${lesson.minutes} min · improvised with Marco'
                      : '${lesson.minutes} min · ${lesson.beats.length} beats',
                  style: t.bodySmall,
                ),
              ],
            ),
          ),
          Icon(
            done
                ? Icons.check_circle_rounded
                : Icons.arrow_forward_ios_rounded,
            size: done ? 22 : 14,
            color: done ? AppColors.accent : AppColors.faint,
          ),
        ],
      ),
    );
  }
}

class _LessonNumber extends StatelessWidget {
  const _LessonNumber({required this.number, required this.done});
  final int number;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: done ? AppColors.ink : AppColors.paper,
        shape: BoxShape.circle,
        border: Border.all(
          color: done ? AppColors.ink : AppColors.hairlineStrong,
          width: 1,
        ),
      ),
      child: Text(
        '$number',
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: done ? Colors.white : AppColors.inkSoft,
              fontSize: 14,
            ),
      ),
    );
  }
}

class _ComingSoonCard extends StatelessWidget {
  const _ComingSoonCard({required this.course});
  final LanguageCourse course;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      color: AppColors.paper,
      borderColor: AppColors.hairlineStrong,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TagPill(label: 'COMING SOON', icon: Icons.schedule_rounded),
          const SizedBox(height: 14),
          Text('${course.name} is being recorded.', style: t.titleLarge),
          const SizedBox(height: 6),
          Text(
            'Your teacher is in the booth. We\'ll ping you the moment '
            '${course.name} drops — try Spanish in the meantime.',
            style: t.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _CourseSwitcher extends StatelessWidget {
  const _CourseSwitcher({required this.currentCode});
  final String currentCode;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Switch language', style: t.titleMedium),
        const SizedBox(height: 12),
        SizedBox(
          height: 90,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: kCourses.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final c = kCourses[i];
              final selected = c.code == currentCode;
              return _LanguageChip(
                course: c,
                selected: selected,
                comingSoon: c.lessons.isEmpty,
                onTap: c.lessons.isEmpty
                    ? null
                    : () => context.read<AppState>().selectCourse(c.code),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({
    required this.course,
    required this.selected,
    required this.comingSoon,
    required this.onTap,
  });
  final LanguageCourse course;
  final bool selected;
  final bool comingSoon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Opacity(
      opacity: comingSoon ? 0.5 : 1,
      child: Material(
        color: selected ? AppColors.ink : AppColors.canvas,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Container(
            width: 110,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              border: Border.all(
                color: selected ? AppColors.ink : AppColors.hairline,
              ),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(course.flagEmoji, style: const TextStyle(fontSize: 22)),
                const Spacer(),
                Text(
                  course.name,
                  style: t.labelLarge?.copyWith(
                    color: selected ? Colors.white : AppColors.ink,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
