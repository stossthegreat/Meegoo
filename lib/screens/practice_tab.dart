import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/page_chrome.dart';
import '../widgets/primary_button.dart';
import '../widgets/soft_card.dart';

/// Practice = a stack of voice prompts drawn from the lessons you've already
/// done. The whole tab is a swipeable rolodex of "say this in your language".
class PracticeTab extends StatelessWidget {
  const PracticeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final course = state.selectedCourse;
    final t = Theme.of(context).textTheme;

    final pool = _promptPool(course, state.completedLessons);

    return PageChrome(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Text('Practice.', style: t.displayMedium),
          const SizedBox(height: 8),
          Text(
            'Real sentences, on demand. Tap a card and say it out loud — your '
            'voice is the muscle.',
            style: t.bodyLarge?.copyWith(color: AppColors.inkSoft),
          ),
          const SizedBox(height: 24),
          if (pool.isEmpty)
            _EmptyPractice()
          else ...[
            _PracticeStats(pool: pool),
            const SizedBox(height: 22),
            Text('From your lessons', style: t.titleLarge),
            const SizedBox(height: 12),
            ...pool.map((p) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _PromptCard(prompt: p),
                )),
            const SizedBox(height: 18),
            PrimaryButton(
              label: 'Free-form chat with teacher',
              icon: Icons.chat_bubble_outline_rounded,
              accent: true,
              onPressed: () => _showChatComingSoon(context),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Open conversation. Pro feature.',
                style: t.bodySmall,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showChatComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.ink,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md)),
        content: const Text(
          'Free-form chat is in the next drop.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

class _PracticePrompt {
  const _PracticePrompt({
    required this.cue,
    required this.target,
    required this.lessonNumber,
    this.ipa,
  });
  final String cue;
  final String target;
  final int lessonNumber;
  final String? ipa;
}

List<_PracticePrompt> _promptPool(LanguageCourse course, Set<String> done) {
  final out = <_PracticePrompt>[];
  for (final l in course.lessons) {
    if (!done.contains(l.id)) continue;
    for (final b in l.beats) {
      if (b.kind == BeatKind.prompt &&
          b.englishCue != null &&
          b.targetPhrase != null) {
        out.add(_PracticePrompt(
          cue: b.englishCue!,
          target: b.targetPhrase!,
          ipa: b.targetIpa,
          lessonNumber: l.number,
        ));
      }
    }
  }
  // If nothing's done yet, seed with lesson 1 prompts so the tab isn't empty.
  if (out.isEmpty && course.lessons.isNotEmpty) {
    final l = course.lessons.first;
    for (final b in l.beats.take(8)) {
      if (b.kind == BeatKind.prompt &&
          b.englishCue != null &&
          b.targetPhrase != null) {
        out.add(_PracticePrompt(
          cue: b.englishCue!,
          target: b.targetPhrase!,
          ipa: b.targetIpa,
          lessonNumber: l.number,
        ));
      }
    }
  }
  return out;
}

class _PracticeStats extends StatelessWidget {
  const _PracticeStats({required this.pool});
  final List<_PracticePrompt> pool;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: SoftCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${pool.length}',
                    style: t.displaySmall?.copyWith(height: 1)),
                const SizedBox(height: 4),
                Text('SENTENCES READY',
                    style: t.labelMedium?.copyWith(
                      color: AppColors.mute,
                      fontSize: 10,
                    )),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SoftCard(
            padding: const EdgeInsets.all(18),
            color: AppColors.ink,
            borderColor: AppColors.ink,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('5 min',
                    style: t.displaySmall?.copyWith(
                      height: 1,
                      color: Colors.white,
                    )),
                const SizedBox(height: 4),
                Text('TODAY\'S WARMUP',
                    style: t.labelMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 10,
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PromptCard extends StatefulWidget {
  const _PromptCard({required this.prompt});
  final _PracticePrompt prompt;

  @override
  State<_PromptCard> createState() => _PromptCardState();
}

class _PromptCardState extends State<_PromptCard> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      onTap: () => setState(() => _revealed = !_revealed),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TagPill(label: 'L${widget.prompt.lessonNumber}'),
              const Spacer(),
              Icon(
                _revealed
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.faint,
                size: 18,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text('"${widget.prompt.cue}"',
              style: t.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w500, height: 1.3)),
          const SizedBox(height: 14),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 220),
            crossFadeState: _revealed
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: Row(
              children: [
                const Icon(Icons.mic_none_rounded,
                    color: AppColors.accent, size: 18),
                const SizedBox(width: 8),
                Text('Say it. Then tap to reveal.', style: t.bodySmall),
              ],
            ),
            secondChild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.prompt.target,
                    style: t.headlineMedium?.copyWith(
                      color: AppColors.accentDeep,
                      fontWeight: FontWeight.w600,
                    )),
                if (widget.prompt.ipa != null) ...[
                  const SizedBox(height: 4),
                  Text(widget.prompt.ipa!,
                      style: t.bodySmall?.copyWith(
                          color: AppColors.mute,
                          fontStyle: FontStyle.italic)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyPractice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      color: AppColors.paper,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.mic_none_rounded,
              color: AppColors.accent, size: 26),
          const SizedBox(height: 14),
          Text('Practice unlocks after lesson 1.', style: t.titleLarge),
          const SizedBox(height: 6),
          Text(
            'Every prompt you say in a lesson lands here, ready to drill any '
            'time you have a free minute.',
            style: t.bodyMedium,
          ),
        ],
      ),
    );
  }
}
