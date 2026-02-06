import 'package:flutter/material.dart';
import '../../tokens/ds_spacing.dart';

class DSSpacingBox extends StatelessWidget {

  const DSSpacingBox.quaternary({super.key})
      : height = DSSpacing.quaternary,
        width = DSSpacing.quaternary;

  const DSSpacingBox.tertiary({super.key})
      : height = DSSpacing.tertiary,
        width = DSSpacing.tertiary;

  const DSSpacingBox.secondary({super.key})
      : height = DSSpacing.secondary,
        width = DSSpacing.secondary;

  const DSSpacingBox.primary({super.key})
      : height = DSSpacing.primary,
        width = DSSpacing.primary;

  const DSSpacingBox.xLarge({super.key})
      : height = DSSpacing.xLarge,
        width = DSSpacing.xLarge;

  const DSSpacingBox.xxLarge({super.key})
      : height = DSSpacing.xxLarge,
        width = DSSpacing.xxLarge;

  const DSSpacingBox.huge({super.key})
      : height = DSSpacing.huge,
        width = DSSpacing.huge;

  const DSSpacingBox.xHuge({super.key})
      : height = DSSpacing.xHuge,
        width = DSSpacing.xHuge;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height, width: width);
  }
}
