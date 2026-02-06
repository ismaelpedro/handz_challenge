import 'package:flutter/material.dart';

import '../../theme/ds_theme_context.dart';
import '../../tokens/ds_radius.dart';
import '../../tokens/ds_spacing.dart';

class DSCard extends StatelessWidget {
  const DSCard({
    required this.child,
    super.key,
    this.padding,
    this.hasShadow = true,
  });
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool hasShadow;

  @override
  Widget build(BuildContext context) {
    final dsTheme = context.dsTheme;

    return Container(
      padding: padding ?? const EdgeInsets.all(DSSpacing.primary),
      decoration: BoxDecoration(
        color: dsTheme.surface,
        borderRadius: BorderRadius.circular(DSRadius.large),
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: child,
    );
  }
}
