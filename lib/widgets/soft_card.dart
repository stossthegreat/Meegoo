import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// A clean, hairline-bordered card. No heavy shadows. The default surface for
/// lesson rows, language tiles, stat blocks, settings rows.
class SoftCard extends StatelessWidget {
  const SoftCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(20),
    this.color,
    this.borderColor,
    this.radius,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color? color;
  final Color? borderColor;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final r = radius ?? AppRadius.lg;
    return Material(
      color: color ?? AppColors.canvas,
      borderRadius: BorderRadius.circular(r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(r),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            border: Border.all(
              color: borderColor ?? AppColors.hairline,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(r),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Tiny pill — used for level / minutes / "new" tags.
class TagPill extends StatelessWidget {
  const TagPill({
    super.key,
    required this.label,
    this.icon,
    this.accent = false,
  });

  final String label;
  final IconData? icon;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final bg = accent ? AppColors.accentSoft : AppColors.paper;
    final fg = accent ? AppColors.accentDeep : AppColors.inkSoft;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: fg,
                  fontSize: 11,
                  letterSpacing: 0.4,
                ),
          ),
        ],
      ),
    );
  }
}
