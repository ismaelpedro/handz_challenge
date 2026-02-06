import 'package:flutter/material.dart';

import '../../theme/ds_theme.dart';
import '../../theme/ds_theme_context.dart';
import '../../tokens/ds_radius.dart';
import '../../tokens/ds_spacing.dart';
import '../../tokens/ds_typography.dart';

enum DSButtonVariant { primary, secondary }

enum DSButtonSize { standard, small }

class DSButton extends StatelessWidget {
  const DSButton({
    required this.label,
    super.key,
    this.onPressed,
    this.variant = DSButtonVariant.primary,
    this.size = DSButtonSize.standard,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
  });

  final String label;

  final VoidCallback? onPressed;

  final DSButtonVariant variant;

  final DSButtonSize size;

  final bool isLoading;

  final bool isDisabled;

  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final dsTheme = context.dsTheme;
    final bool isButtonEnabled = !isDisabled && !isLoading && onPressed != null;
    final Color backgroundColor = _getBackgroundColor(dsTheme);
    final Color foregroundColor = _getForegroundColor(dsTheme);
    final Color? borderColor = _getBorderColor(dsTheme);
    final double height = size == DSButtonSize.standard ? 54 : 40;

    return Semantics(
      button: true,
      enabled: isButtonEnabled,
      label: label,
      hint: isLoading ? 'Loading' : null,
      container: true,
      child: AnimatedScale(
        scale: isButtonEnabled ? 1.0 : 0.98,
        duration: const Duration(milliseconds: 100),
        child: Container(
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(DSRadius.large),
            boxShadow: variant == DSButtonVariant.primary && isButtonEnabled
                ? [
                    BoxShadow(
                      color: dsTheme.primary.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(DSRadius.large),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: isButtonEnabled ? onPressed : null,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: size == DSButtonSize.standard ? DSSpacing.xLarge : DSSpacing.primary,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(DSRadius.large),
                  border: borderColor != null ? Border.all(color: borderColor, width: 2) : null,
                ),
                child: Center(
                  child: isLoading
                      ? _LoadingIndicator(color: foregroundColor, size: size)
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (icon != null) ...[
                              Icon(icon,
                                  color: foregroundColor,
                                  size: size == DSButtonSize.standard ? 20 : 16),
                              const SizedBox(width: DSSpacing.tertiary),
                            ],
                            Text(
                              label.toUpperCase(),
                              style: (size == DSButtonSize.standard
                                      ? DSTypography.button
                                      : DSTypography.body2)
                                  .copyWith(
                                color: foregroundColor,
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor(DSTheme dsTheme) {
    if (isDisabled) return dsTheme.surface;
    switch (variant) {
      case DSButtonVariant.primary:
        return dsTheme.primary;
      case DSButtonVariant.secondary:
        return Colors.transparent;
    }
  }

  Color _getForegroundColor(DSTheme dsTheme) {
    if (isDisabled) return dsTheme.onSurface.withValues(alpha: 0.38);
    switch (variant) {
      case DSButtonVariant.primary:
        return dsTheme.onPrimary;
      case DSButtonVariant.secondary:
        return dsTheme.primary;
    }
  }

  Color? _getBorderColor(DSTheme dsTheme) {
    if (isDisabled) return dsTheme.onSurface.withValues(alpha: 0.12);
    switch (variant) {
      case DSButtonVariant.primary:
        return null;
      case DSButtonVariant.secondary:
        return dsTheme.primary;
    }
  }
}

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator({required this.color, required this.size});
  final Color color;
  final DSButtonSize size;

  @override
  Widget build(BuildContext context) {
    final double indicatorSize = size == DSButtonSize.standard ? 24 : 18;
    return SizedBox(
      height: indicatorSize,
      width: indicatorSize,
      child: CircularProgressIndicator(
        strokeWidth: 3,
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}
