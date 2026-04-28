import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/primary_button.dart';
import '../widgets/soft_card.dart';
import 'paywall_screen.dart';

/// Where the app gets a soul. The Teacher Persona prompt is the headline —
/// the user can rewrite their teacher's character in plain English and the
/// app rolls with it. That's the viral feature.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final t = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.canvas,
      appBar: AppBar(
        title: Text('Settings', style: t.titleLarge),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SectionLabel(label: 'YOU'),
            SoftCard(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [
                  _SettingsRow(
                    icon: Icons.person_outline_rounded,
                    title: 'Name',
                    trailing: state.learnerName.isEmpty
                        ? 'Not set'
                        : state.learnerName,
                  ),
                  const Divider(),
                  _SettingsRow(
                    icon: Icons.translate_rounded,
                    title: 'Learning',
                    trailing:
                        '${state.selectedCourse.flagEmoji}  ${state.selectedCourse.name}',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _SectionLabel(label: 'YOUR TEACHER'),
            const _PersonaCard(),
            const SizedBox(height: 28),
            _SectionLabel(label: 'PRO'),
            _ProRow(isPro: state.isPro),
            const SizedBox(height: 28),
            _SectionLabel(label: 'APP'),
            SoftCard(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: const [
                  _SettingsRow(
                    icon: Icons.notifications_none_rounded,
                    title: 'Daily reminder',
                    trailing: '8:00 AM',
                  ),
                  Divider(),
                  _SettingsRow(
                    icon: Icons.volume_up_outlined,
                    title: 'Voice speed',
                    trailing: 'Natural',
                  ),
                  Divider(),
                  _SettingsRow(
                    icon: Icons.info_outline_rounded,
                    title: 'About',
                    trailing: 'v1.0',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            Center(
              child: Text(
                'Made for the people who tried apps and never spoke a word.',
                textAlign: TextAlign.center,
                style: t.bodySmall?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: AppColors.faint,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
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

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.trailing,
  });
  final IconData icon;
  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return InkWell(
      onTap: null,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.inkSoft),
            const SizedBox(width: 14),
            Expanded(child: Text(title, style: t.titleMedium)),
            Text(trailing,
                style: t.bodyMedium?.copyWith(color: AppColors.mute)),
          ],
        ),
      ),
    );
  }
}

class _PersonaCard extends StatefulWidget {
  const _PersonaCard();

  @override
  State<_PersonaCard> createState() => _PersonaCardState();
}

class _PersonaCardState extends State<_PersonaCard> {
  late final TextEditingController _ctrl;
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: context.read<AppState>().teacherPersona);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: AppColors.ink,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome_rounded,
                    color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Teacher Persona', style: t.titleLarge),
                    Text('Rewrite who teaches you.',
                        style: t.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                  color: _editing ? AppColors.ink : AppColors.hairline),
            ),
            child: TextField(
              controller: _ctrl,
              maxLines: null,
              minLines: 4,
              onTap: () => setState(() => _editing = true),
              cursorColor: AppColors.accent,
              style: t.bodyLarge?.copyWith(height: 1.45),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isCollapsed: true,
                hintText: 'Describe your dream teacher in plain English…',
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _kPresets
                .map((p) => _PresetChip(
                      label: p.$1,
                      onTap: () {
                        setState(() {
                          _ctrl.text = p.$2;
                          _editing = true;
                        });
                      },
                    ))
                .toList(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: GhostButton(
                  label: 'Reset',
                  onPressed: () async {
                    await context.read<AppState>().resetPersona();
                    if (!mounted) return;
                    setState(() {
                      _ctrl.text = context.read<AppState>().teacherPersona;
                      _editing = false;
                    });
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: PrimaryButton(
                  label: 'Save persona',
                  icon: Icons.check_rounded,
                  onPressed: () async {
                    await context.read<AppState>().setPersona(_ctrl.text);
                    if (!context.mounted) return;
                    setState(() => _editing = false);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: AppColors.ink,
                        behavior: SnackBarBehavior.floating,
                        margin: const EdgeInsets.all(20),
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppRadius.md)),
                        content: const Text(
                          'Your teacher just changed personality.',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.canvas,
      borderRadius: BorderRadius.circular(AppRadius.pill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.hairlineStrong),
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.ink,
                  fontSize: 12,
                  letterSpacing: 0,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}

const List<(String, String)> _kPresets = [
  (
    'The cool aunt',
    'A warm, slightly mischievous aunt in her 50s. Calls you "amor", drops the '
        'occasional "trust me", treats every mistake as a charming detour. '
        'Big believer in you. Never bored.'
  ),
  (
    'The tough coach',
    'A precise, no-nonsense coach. Short sentences. Real respect when you nail '
        'something. Will gently call you out when you\'re cheating yourself. '
        'Believes you\'re capable of more than you think.'
  ),
  (
    'The Brooklyn comic',
    'A fast-talking comedian from Brooklyn who happens to know nine languages. '
        'Cracks dry one-liners, treats the lesson like a late-night set. '
        'Surprisingly patient under the swagger.'
  ),
  (
    'The monk',
    'Calm. Spacious. Speaks slowly with long pauses. Treats every sentence '
        'like a small ceremony. Never rushes. Never raises the voice.'
  ),
];

class _ProRow extends StatelessWidget {
  const _ProRow({required this.isPro});
  final bool isPro;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          fullscreenDialog: true,
          builder: (_) => const PaywallScreen(),
        ),
      ),
      padding: const EdgeInsets.all(18),
      borderColor: isPro ? AppColors.accent : AppColors.hairline,
      color: isPro ? AppColors.accentSoft : AppColors.canvas,
      child: Row(
        children: [
          Icon(
            isPro ? Icons.workspace_premium : Icons.workspace_premium_outlined,
            color: isPro ? AppColors.accentDeep : AppColors.ink,
            size: 22,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(isPro ? 'meego Pro' : 'Unlock meego Pro',
                    style: t.titleMedium),
                const SizedBox(height: 2),
                Text(
                  isPro
                      ? 'All languages, free-form chat, persona unlocked.'
                      : 'Free-form chat, all languages, custom persona.',
                  style: t.bodySmall,
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded,
              size: 14, color: AppColors.faint),
        ],
      ),
    );
  }
}
