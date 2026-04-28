import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../data/courses.dart';
import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/meego_mark.dart';
import '../widgets/primary_button.dart';
import '../widgets/soft_card.dart';

/// Three-step onboarding. The first impression. Hero serif type, lots of
/// breathing room, a single primary action per screen.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageCtrl = PageController();
  final _nameCtrl = TextEditingController();
  String _selectedCode = 'es';
  int _index = 0;

  @override
  void dispose() {
    _pageCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_index < 2) {
      _pageCtrl.nextPage(
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    final state = context.read<AppState>();
    await state.finishOnboarding(
      name: _nameCtrl.text,
      courseCode: _selectedCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            _ProgressDots(index: _index),
            Expanded(
              child: PageView(
                controller: _pageCtrl,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => setState(() => _index = i),
                children: [
                  _HeroPanel(),
                  _LanguagePanel(
                    selectedCode: _selectedCode,
                    onSelect: (code) => setState(() => _selectedCode = code),
                  ),
                  _NamePanel(controller: _nameCtrl),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
              child: PrimaryButton(
                label: _index == 2 ? 'Begin' : 'Continue',
                icon: _index == 2 ? Icons.arrow_forward_rounded : null,
                onPressed: _next,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressDots extends StatelessWidget {
  const _ProgressDots({required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      child: Row(
        children: List.generate(3, (i) {
          final active = i == index;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 320),
              margin: EdgeInsets.only(right: i == 2 ? 0 : 6),
              height: 3,
              decoration: BoxDecoration(
                color: active ? AppColors.ink : AppColors.hairline,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          _Wordmark(),
          const Spacer(),
          const Center(child: MeegoMarkAnimated(size: 132)),
          const SizedBox(height: 32),
          Text(
            'Speak a language\nin a weekend.',
            style: t.displayLarge?.copyWith(height: 1.0),
          ),
          const SizedBox(height: 24),
          Text(
            'No flashcards. No vocab lists. Just a teacher in your ear, '
            'building real sentences with you from the very first minute.',
            style: t.bodyLarge?.copyWith(color: AppColors.inkSoft),
          ),
          const Spacer(),
          Row(
            children: [
              const Icon(Icons.graphic_eq_rounded,
                  color: AppColors.accent, size: 18),
              const SizedBox(width: 10),
              Text('Voice-first.   Cheat-code fast.',
                  style: t.labelMedium?.copyWith(color: AppColors.inkSoft)),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _LanguagePanel extends StatelessWidget {
  const _LanguagePanel({required this.selectedCode, required this.onSelect});
  final String selectedCode;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
      physics: const BouncingScrollPhysics(),
      children: [
        Text('Pick your\nfirst language.', style: t.displaySmall),
        const SizedBox(height: 12),
        Text(
          'You can change this any time. Spanish is the smoothest place to '
          'feel the magic for the first time.',
          style: t.bodyMedium,
        ),
        const SizedBox(height: 24),
        ...kCourses.map((c) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _LanguageRow(
                course: c,
                selected: c.code == selectedCode,
                comingSoon: c.lessons.isEmpty,
                onTap: () => onSelect(c.code),
              ),
            )),
      ],
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.course,
    required this.selected,
    required this.comingSoon,
    required this.onTap,
  });

  final LanguageCourse course;
  final bool selected;
  final bool comingSoon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      onTap: comingSoon ? null : onTap,
      borderColor: selected ? AppColors.ink : AppColors.hairline,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Text(course.flagEmoji, style: const TextStyle(fontSize: 30)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(course.name, style: t.titleLarge),
                    const SizedBox(width: 10),
                    Text(course.nativeName,
                        style: t.bodySmall?.copyWith(
                            color: AppColors.mute,
                            fontStyle: FontStyle.italic)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  comingSoon ? 'Coming soon' : course.tagline,
                  style: t.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (selected)
            const Icon(Icons.check_circle_rounded,
                color: AppColors.accent, size: 22)
          else if (comingSoon)
            Icon(Icons.lock_outline_rounded,
                color: AppColors.faint.withValues(alpha: 0.9), size: 18)
          else
            const Icon(Icons.radio_button_unchecked,
                color: AppColors.faint, size: 22),
        ],
      ),
    );
  }
}

class _NamePanel extends StatelessWidget {
  const _NamePanel({required this.controller});
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          Text('What should\nyour teacher\ncall you?',
              style: t.displaySmall?.copyWith(height: 1.04)),
          const SizedBox(height: 18),
          Text(
            'Your teacher uses your name in lessons. Anything you like — your '
            'real name or one you wish you had.',
            style: t.bodyMedium,
          ),
          const SizedBox(height: 28),
          TextField(
            controller: controller,
            autofocus: true,
            inputFormatters: [LengthLimitingTextInputFormatter(40)],
            textCapitalization: TextCapitalization.words,
            style: t.headlineMedium?.copyWith(letterSpacing: -0.4),
            cursorColor: AppColors.accent,
            decoration: InputDecoration(
              hintText: 'Your name',
              hintStyle: t.headlineMedium?.copyWith(
                color: AppColors.faint,
                letterSpacing: -0.4,
              ),
              border: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.hairline, width: 1),
              ),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.hairline, width: 1),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.ink, width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const MeegoMark(size: 32),
        const SizedBox(width: 10),
        Text(
          'meego',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 20,
                letterSpacing: -0.4,
              ),
        ),
      ],
    );
  }
}
