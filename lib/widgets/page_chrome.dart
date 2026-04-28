import 'package:flutter/material.dart';

import '../screens/paywall_screen.dart';
import '../screens/settings_screen.dart';
import '../theme/tokens.dart';
import 'level_chip.dart';
import 'meego_mark.dart';

/// Standard page scaffold for the three tabs. Top-left: level chip.
/// Top-right: paywall + settings icons. Identical shape on every tab so
/// the chrome disappears.
class PageChrome extends StatelessWidget {
  const PageChrome({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(24, 8, 24, 140),
    this.scrollable = true,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const _ChromeBar(),
            Expanded(
              child: scrollable
                  ? SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: padding,
                      child: child,
                    )
                  : Padding(padding: padding, child: child),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChromeBar extends StatelessWidget {
  const _ChromeBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 10, left: 4),
            child: MeegoMark(size: 28),
          ),
          const LevelChip(),
          const Spacer(),
          _ChromeIcon(
            icon: Icons.workspace_premium_outlined,
            tooltip: 'Pro',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                fullscreenDialog: true,
                builder: (_) => const PaywallScreen(),
              ),
            ),
          ),
          const SizedBox(width: 2),
          _ChromeIcon(
            icon: Icons.tune_rounded,
            tooltip: 'Settings',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChromeIcon extends StatelessWidget {
  const _ChromeIcon({
    required this.icon,
    required this.onTap,
    required this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(icon, size: 22, color: AppColors.ink),
          ),
        ),
      ),
    );
  }
}
