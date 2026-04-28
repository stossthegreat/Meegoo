import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/products.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../widgets/meego_mark.dart';
import '../widgets/primary_button.dart';
import '../widgets/soft_card.dart';

/// The paywall. Hero promise on top, tight bullet list, two clear options
/// (annual default), the small "restore" link. White background, single
/// accent for the chosen plan.
class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  int _planIndex = 0; // 0 annual, 1 monthly

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => _restore(context),
                    style: TextButton.styleFrom(
                        foregroundColor: AppColors.inkSoft),
                    child: const Text('Restore'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(28, 4, 28, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const MeegoMark(size: 56, expressive: true),
                    const SizedBox(height: 22),
                    Text('Speak any\nlanguage. Period.',
                        style: t.displayMedium?.copyWith(height: 1.04)),
                    const SizedBox(height: 14),
                    Text(
                      'Most apps give you a vocabulary. meego gives you a '
                      'voice. Pro unlocks every language, every persona, '
                      'every minute.',
                      style: t.bodyLarge?.copyWith(color: AppColors.inkSoft),
                    ),
                    const SizedBox(height: 26),
                    const _Bullet(
                      text: 'All 8 languages, every lesson, no caps.',
                      icon: Icons.translate_rounded,
                    ),
                    const _Bullet(
                      text:
                          'Free-form chat. Talk to your teacher about anything.',
                      icon: Icons.forum_outlined,
                    ),
                    const _Bullet(
                      text: 'Custom teacher personas — swap voices, accents, '
                          'whole personalities.',
                      icon: Icons.auto_awesome_rounded,
                    ),
                    const _Bullet(
                      text: 'Offline lessons for the plane.',
                      icon: Icons.flight_takeoff_rounded,
                    ),
                    const SizedBox(height: 26),
                    ...List.generate(kPlans.length, (i) {
                      final plan = kPlans[i];
                      return Padding(
                        padding: EdgeInsets.only(
                            bottom: i == kPlans.length - 1 ? 0 : 10),
                        child: _PlanCard(
                          selected: _planIndex == i,
                          onTap: () => setState(() => _planIndex = i),
                          title: plan.title,
                          price: plan.fallbackPrice,
                          perInterval: plan.fallbackInterval,
                          footnote: plan.footnote,
                          badge: plan.badge,
                        ),
                      );
                    }),
                    const SizedBox(height: 22),
                    Center(
                      child: Text(
                        '7-day free trial · cancel before it ends',
                        style: t.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 24),
              child: PrimaryButton(
                label: 'Start free trial',
                icon: Icons.arrow_forward_rounded,
                accent: true,
                onPressed: () => _purchase(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _purchase(BuildContext context) async {
    final productId = kPlans[_planIndex].productId;
    // TODO: wire up StoreKit / BillingClient via in_app_purchase. For now we
    // just flag the local Pro state so the rest of the app reflects the
    // purchase intent. The product ID we'd hand to the store is logged for
    // CodeMagic build-side QA.
    debugPrint('[paywall] purchasing $productId');
    await context.read<AppState>().setPro(true);
    if (!context.mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.ink,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        content: const Text(
          'Welcome to Pro. Every language is yours.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Future<void> _restore(BuildContext context) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Nothing to restore yet.')),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text, required this.icon});
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.paper,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, size: 16, color: AppColors.ink),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(text,
                  style: t.bodyLarge?.copyWith(color: AppColors.ink)),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.selected,
    required this.onTap,
    required this.title,
    required this.price,
    required this.perInterval,
    required this.footnote,
    this.badge,
  });

  final bool selected;
  final VoidCallback onTap;
  final String title;
  final String price;
  final String perInterval;
  final String footnote;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SoftCard(
      onTap: onTap,
      borderColor: selected ? AppColors.accent : AppColors.hairline,
      color: selected ? AppColors.accentSoft : AppColors.canvas,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? AppColors.accent : AppColors.faint,
                width: 2,
              ),
              color: selected ? AppColors.accent : Colors.transparent,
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
                Row(
                  children: [
                    Text(title, style: t.titleLarge),
                    if (badge != null) ...[
                      const SizedBox(width: 8),
                      TagPill(label: badge!, accent: true),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(footnote, style: t.bodySmall),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(price, style: t.titleLarge),
              Text(perInterval, style: t.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}
