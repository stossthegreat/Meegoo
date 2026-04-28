import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/lesson.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/primary_button.dart';
import '../widgets/soft_card.dart';

/// Voice-first lesson player. One beat at a time, in big calm typography.
/// The teacher's line is the hero. Below it: the cue, the target sentence
/// (revealed after the learner attempts), and a single mic button.
class LessonPlayerScreen extends StatefulWidget {
  const LessonPlayerScreen({super.key, required this.lesson});
  final Lesson lesson;

  @override
  State<LessonPlayerScreen> createState() => _LessonPlayerScreenState();
}

class _LessonPlayerScreenState extends State<LessonPlayerScreen>
    with SingleTickerProviderStateMixin {
  int _beatIndex = 0;
  bool _revealed = false;
  late final AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  LessonBeat get _beat => widget.lesson.beats[_beatIndex];
  bool get _isLast => _beatIndex == widget.lesson.beats.length - 1;
  double get _progress =>
      (_beatIndex + 1) / widget.lesson.beats.length.clamp(1, 9999);

  void _next() {
    if (_isLast) {
      _finish();
      return;
    }
    setState(() {
      _beatIndex += 1;
      _revealed = _beat.kind != BeatKind.prompt;
    });
  }

  void _back() {
    if (_beatIndex == 0) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _beatIndex -= 1;
      _revealed = _beat.kind != BeatKind.prompt;
    });
  }

  Future<void> _finish() async {
    await context.read<AppState>().markLessonComplete(widget.lesson.id);
    if (!mounted) return;
    showDialog(
      context: context,
      barrierColor: AppColors.ink.withValues(alpha: 0.4),
      builder: (_) => _CompletionDialog(lesson: widget.lesson),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.lesson.beats.isEmpty) {
      return _LiveLessonPreview(lesson: widget.lesson);
    }
    final beat = _beat;
    final isPrompt = beat.kind == BeatKind.prompt;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            _PlayerHeader(
              lesson: widget.lesson,
              progress: _progress,
              onClose: () => Navigator.of(context).pop(),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 12, 28, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _SpeakerChip(speaker: beat.speaker),
                        const SizedBox(width: 8),
                        _BeatKindLabel(kind: beat.kind),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 240),
                          child: Column(
                            key: ValueKey(_beatIndex),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _SpeechLine(beat: beat),
                              const SizedBox(height: 26),
                              if (isPrompt && beat.englishCue != null)
                                _CuePanel(text: beat.englishCue!),
                              if (beat.targetPhrase != null &&
                                  (!isPrompt || _revealed) &&
                                  beat.kind != BeatKind.studentAttempt)
                                Padding(
                                  padding: const EdgeInsets.only(top: 18),
                                  child: _TargetCard(
                                    phrase: beat.targetPhrase!,
                                    ipa: beat.targetIpa,
                                    note: beat.note,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _PlayerFooter(
              kind: beat.kind,
              revealed: _revealed,
              isLast: _isLast,
              pulse: _pulse,
              onMic: () {
                if (isPrompt && !_revealed) {
                  setState(() => _revealed = true);
                } else {
                  _next();
                }
              },
              onBack: _back,
              onSkip: _next,
              onReveal: () => setState(() => _revealed = true),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlayerHeader extends StatelessWidget {
  const _PlayerHeader({
    required this.lesson,
    required this.progress,
    required this.onClose,
  });
  final Lesson lesson;
  final double progress;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LESSON ${lesson.number}',
                        style: t.labelMedium?.copyWith(
                          color: AppColors.mute,
                          fontSize: 11,
                        )),
                    const SizedBox(height: 2),
                    Text(lesson.title,
                        style: t.titleLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              IconButton(
                onPressed: onClose,
                icon: const Icon(Icons.close_rounded),
                color: AppColors.ink,
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 3,
              backgroundColor: AppColors.hairline,
              valueColor: const AlwaysStoppedAnimation(AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

class _BeatKindLabel extends StatelessWidget {
  const _BeatKindLabel({required this.kind});
  final BeatKind kind;

  @override
  Widget build(BuildContext context) {
    final (label, icon, accent) = switch (kind) {
      BeatKind.teach =>
        ('TEACHING', Icons.record_voice_over_outlined, false),
      BeatKind.prompt => ('YOUR TURN', Icons.mic_none_rounded, true),
      BeatKind.reveal => ('THE ANSWER', Icons.flag_outlined, false),
      BeatKind.pause => ('BREATH', Icons.air_rounded, false),
      BeatKind.studentAttempt =>
        ('TRYING', Icons.format_quote_rounded, false),
      BeatKind.correction =>
        ('CORRECTION', Icons.tune_rounded, false),
    };
    return TagPill(label: label, icon: icon, accent: accent);
  }
}

/// Small chip showing who's speaking — Marco / Alex / Sam / You. Each has
/// its own dot colour so the eye learns the cast at a glance.
class _SpeakerChip extends StatelessWidget {
  const _SpeakerChip({required this.speaker});
  final Speaker speaker;

  @override
  Widget build(BuildContext context) {
    final color = switch (speaker) {
      Speaker.teacher => AppColors.ink,
      Speaker.alex => const Color(0xFF2563EB),
      Speaker.sam => const Color(0xFF7C3AED),
      Speaker.you => AppColors.accent,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            speaker.label.toUpperCase(),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.ink,
                  fontSize: 10,
                  letterSpacing: 0.6,
                ),
          ),
        ],
      ),
    );
  }
}

/// Renders the spoken line. Marco gets the big serif treatment; the two
/// study-buddies get a quote-style block in body type so Marco's voice
/// stays the dominant visual.
class _SpeechLine extends StatelessWidget {
  const _SpeechLine({required this.beat});
  final LessonBeat beat;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final isStudent =
        beat.speaker == Speaker.alex || beat.speaker == Speaker.sam;

    if (!isStudent) {
      return Text(beat.teacherSays,
          style: t.headlineMedium?.copyWith(
            height: 1.32,
            fontWeight: FontWeight.w500,
          ));
    }

    final accent = beat.speaker == Speaker.alex
        ? const Color(0xFF2563EB)
        : const Color(0xFF7C3AED);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: accent, width: 3)),
      ),
      child: Text(
        beat.teacherSays,
        style: t.titleLarge?.copyWith(
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.w500,
          color: AppColors.inkSoft,
          height: 1.4,
        ),
      ),
    );
  }
}

class _CuePanel extends StatelessWidget {
  const _CuePanel({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SAY THIS',
              style: t.labelMedium
                  ?.copyWith(color: AppColors.mute, fontSize: 11)),
          const SizedBox(height: 8),
          Text('"$text"',
              style: t.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w500, height: 1.3)),
        ],
      ),
    );
  }
}

class _TargetCard extends StatelessWidget {
  const _TargetCard({required this.phrase, this.ipa, this.note});
  final String phrase;
  final String? ipa;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      borderColor: AppColors.accent,
      color: AppColors.accentSoft,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.volume_up_rounded,
                  color: AppColors.accentDeep, size: 18),
              const SizedBox(width: 6),
              Text(
                'TARGET',
                style: t.labelMedium?.copyWith(
                  color: AppColors.accentDeep,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            phrase,
            style: t.headlineMedium?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
          if (ipa != null) ...[
            const SizedBox(height: 6),
            Text(ipa!,
                style: t.bodyMedium?.copyWith(
                  color: AppColors.accentDeep,
                  fontStyle: FontStyle.italic,
                )),
          ],
          if (note != null) ...[
            const SizedBox(height: 12),
            Text(note!, style: t.bodySmall),
          ],
        ],
      ),
    );
  }
}

class _PlayerFooter extends StatelessWidget {
  const _PlayerFooter({
    required this.kind,
    required this.revealed,
    required this.isLast,
    required this.pulse,
    required this.onMic,
    required this.onBack,
    required this.onSkip,
    required this.onReveal,
  });

  final BeatKind kind;
  final bool revealed;
  final bool isLast;
  final AnimationController pulse;
  final VoidCallback onMic;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onReveal;

  @override
  Widget build(BuildContext context) {
    final isPrompt = kind == BeatKind.prompt;
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.hairline, width: 1)),
      ),
      child: Column(
        children: [
          if (isPrompt)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                revealed
                    ? 'Did you nail it?'
                    : 'Take your time. Hold the mic and say it out loud.',
                style: t.bodySmall,
              ),
            ),
          Row(
            children: [
              IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.chevron_left_rounded),
                iconSize: 28,
                color: AppColors.inkSoft,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Center(
                  child: _MicButton(
                    isPrompt: isPrompt,
                    revealed: revealed,
                    isLast: isLast,
                    pulse: pulse,
                    onTap: onMic,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              if (isPrompt && !revealed)
                TextButton(
                  onPressed: onReveal,
                  style: TextButton.styleFrom(
                      foregroundColor: AppColors.inkSoft),
                  child: const Text('Show'),
                )
              else
                IconButton(
                  onPressed: onSkip,
                  icon: const Icon(Icons.chevron_right_rounded),
                  iconSize: 28,
                  color: AppColors.inkSoft,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MicButton extends StatelessWidget {
  const _MicButton({
    required this.isPrompt,
    required this.revealed,
    required this.isLast,
    required this.pulse,
    required this.onTap,
  });
  final bool isPrompt;
  final bool revealed;
  final bool isLast;
  final AnimationController pulse;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final showPulse = isPrompt && !revealed;
    final color = showPulse ? AppColors.accent : AppColors.ink;
    final IconData icon = isLast && !showPulse
        ? Icons.check_rounded
        : showPulse
            ? Icons.mic_rounded
            : Icons.arrow_forward_rounded;
    final label =
        showPulse ? 'Hold to speak' : (isLast ? 'Finish' : 'Next');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: pulse,
          builder: (_, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                if (showPulse)
                  Container(
                    width: 92 + 18 * pulse.value,
                    height: 92 + 18 * pulse.value,
                    decoration: BoxDecoration(
                      color: AppColors.accent
                          .withValues(alpha: 0.10 - 0.10 * pulse.value),
                      shape: BoxShape.circle,
                    ),
                  ),
                child!,
              ],
            );
          },
          child: Material(
            color: color,
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onTap,
              customBorder: const CircleBorder(),
              child: SizedBox(
                width: 76,
                height: 76,
                child: Icon(icon, color: Colors.white, size: 30),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.inkSoft,
                  fontSize: 11,
                )),
      ],
    );
  }
}

class _CompletionDialog extends StatelessWidget {
  const _CompletionDialog({required this.lesson});
  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final state = context.watch<AppState>();
    return Dialog(
      backgroundColor: AppColors.canvas,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(28, 32, 28, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded,
                  color: Colors.white, size: 28),
            ),
            const SizedBox(height: 20),
            Text('Lesson done.', style: t.displaySmall),
            const SizedBox(height: 8),
            Text(
              "You just spoke ${lesson.beats.where((b) => b.kind == BeatKind.prompt).length} "
              "real sentences. ${state.streak > 1 ? "Day ${state.streak} of your streak — keep going." : "That's day one. Keep showing up."}",
              style: t.bodyMedium,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: GhostButton(
                    label: 'Done',
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PrimaryButton(
                    label: 'Practise',
                    icon: Icons.graphic_eq_rounded,
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Preview screen shown when a lesson has no authored beats — i.e. it's a
/// "live" lesson where Marco improvises from the curriculum spine via the
/// runtime LLM. Shows the concept-block objectives so the learner knows
/// exactly what they're walking into, then a single Begin button.
class _LiveLessonPreview extends StatelessWidget {
  const _LiveLessonPreview({required this.lesson});
  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 12, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const Spacer(),
                  TagPill(
                    label: 'LIVE WITH MARCO',
                    icon: Icons.graphic_eq_rounded,
                    accent: true,
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${lesson.tier.label.toUpperCase()} · LESSON ${lesson.number}',
                        style: t.labelMedium?.copyWith(
                          color: AppColors.mute,
                          fontSize: 11,
                        )),
                    const SizedBox(height: 8),
                    Text(lesson.title, style: t.displaySmall),
                    const SizedBox(height: 8),
                    Text(lesson.subtitle, style: t.bodyLarge),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.hairline),
                        borderRadius:
                            BorderRadius.circular(AppRadius.lg),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('IN THIS LESSON',
                              style: t.labelMedium?.copyWith(
                                color: AppColors.mute,
                                fontSize: 10,
                              )),
                          const SizedBox(height: 12),
                          ...lesson.objectives.map((o) => Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 5,
                                      height: 5,
                                      margin: const EdgeInsets.only(top: 9),
                                      decoration: const BoxDecoration(
                                        color: AppColors.accent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(o, style: t.bodyMedium),
                                    ),
                                  ],
                                ),
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
              child: PrimaryButton(
                label: 'Begin live lesson',
                icon: Icons.mic_rounded,
                accent: true,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: AppColors.ink,
                      behavior: SnackBarBehavior.floating,
                      margin: const EdgeInsets.all(20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      content: const Text(
                        'Live mode wires up once Marco\'s voice is plugged '
                        'in (next milestone).',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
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

