import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/voice_fab.dart';
import 'learn_tab.dart';
import 'lesson_player_screen.dart';
import 'practice_tab.dart';
import 'profile_tab.dart';

/// Bottom-nav shell. Three tabs (Learn / Practice / Streak) with the voice
/// FAB floating bottom-center over the content. The FAB is the universal
/// "talk to your teacher" gesture — same affordance on every tab.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _tabs = <_TabSpec>[
    _TabSpec('Learn', Icons.auto_awesome_rounded, Icons.auto_awesome_outlined),
    _TabSpec(
        'Practice', Icons.graphic_eq_rounded, Icons.graphic_eq_rounded),
    _TabSpec('Profile', Icons.person_rounded, Icons.person_outline_rounded),
  ];

  void _startSession() {
    final state = context.read<AppState>();
    final course = state.selectedCourse;
    if (course.lessons.isEmpty) return;

    // Map the chosen learner level to a course tier so the FAB always
    // launches a lesson from the tier the dropdown is showing.
    final tier = switch (state.level) {
      LearnerLevel.beginner => CourseTier.foundation,
      LearnerLevel.intermediate => CourseTier.advanced,
      LearnerLevel.advanced => CourseTier.mastery,
    };
    final tierLessons =
        course.lessons.where((l) => l.tier == tier).toList();
    if (tierLessons.isEmpty) return;

    Lesson target;
    final stored = state.currentLessonId;
    if (stored != null) {
      final hit = tierLessons.where((l) => l.id == stored).toList();
      target = hit.isNotEmpty
          ? hit.first
          : tierLessons.firstWhere(
              (l) => !state.completedLessons.contains(l.id),
              orElse: () => tierLessons.first,
            );
    } else {
      target = tierLessons.firstWhere(
        (l) => !state.completedLessons.contains(l.id),
        orElse: () => tierLessons.first,
      );
    }

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => LessonPlayerScreen(lesson: target)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Stack(
        children: [
          IndexedStack(
            index: _index,
            children: const [
              LearnTab(),
              PracticeTab(),
              ProfileTab(),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 12,
            child: Center(
              child: VoiceFab(onTap: _startSession),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomBar(
        index: _index,
        tabs: _tabs,
        onChange: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _TabSpec {
  const _TabSpec(this.label, this.iconActive, this.iconInactive);
  final String label;
  final IconData iconActive;
  final IconData iconInactive;
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.index,
    required this.tabs,
    required this.onChange,
  });

  final int index;
  final List<_TabSpec> tabs;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.canvas,
        border: Border(top: BorderSide(color: AppColors.hairline, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(tabs.length, (i) {
              final t = tabs[i];
              final active = i == index;
              return Expanded(
                child: InkWell(
                  onTap: () => onChange(i),
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        active ? t.iconActive : t.iconInactive,
                        size: 22,
                        color: active ? AppColors.ink : AppColors.faint,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        t.label,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              fontSize: 11,
                              color:
                                  active ? AppColors.ink : AppColors.faint,
                              fontWeight: active
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              letterSpacing: 0.4,
                            ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
