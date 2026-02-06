import 'package:flutter/material.dart';

import '../../theme/ds_theme_context.dart';
import '../../tokens/ds_typography.dart';

enum DSTextVariant {
  headline1,
  headline2,
  body1,
  body2,
  caption,
}

class DSText extends StatelessWidget {

  const DSText.headline1(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.fontWeight,
  }) : variant = DSTextVariant.headline1;

  const DSText.headline2(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.fontWeight,
  }) : variant = DSTextVariant.headline2;

  const DSText.body1(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.fontWeight,
  }) : variant = DSTextVariant.body1;

  const DSText.body2(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.fontWeight,
  }) : variant = DSTextVariant.body2;

  const DSText.caption(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.fontWeight,
  }) : variant = DSTextVariant.caption;
  final String text;
  final DSTextVariant variant;
  final Color? color;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final int? maxLines;
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    final dsTheme = context.dsTheme;
    final baseStyle = _getStyle();

    return Semantics(
      label: text,
      child: Text(
        text,
        textAlign: textAlign,
        overflow: overflow,
        maxLines: maxLines,
        style: baseStyle.copyWith(
          color: color ?? dsTheme.onBackground,
          fontWeight: fontWeight,
        ),
      ),
    );
  }

  TextStyle _getStyle() {
    switch (variant) {
      case DSTextVariant.headline1:
        return DSTypography.headline1;
      case DSTextVariant.headline2:
        return DSTypography.headline2;
      case DSTextVariant.body1:
        return DSTypography.body1;
      case DSTextVariant.body2:
        return DSTypography.body2;
      case DSTextVariant.caption:
        return DSTypography.caption;
    }
  }
}
