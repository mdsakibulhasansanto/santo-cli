import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_sizes.dart';

/// Draws one of the design-system SVG icons ([AppIcons]) in a single colour.
/// Like Flutter's `Icon`, size and colour come from the surrounding
/// [IconTheme] unless given, so icons in buttons, list tiles and app bars
/// pick up the theme automatically.
///
/// The icon always keeps its own size and sits centred, even inside a
/// bigger fixed box (a 44 px tile, a button), exactly like `Icon` does.
class AppIcon extends StatelessWidget {
  const AppIcon(this.asset, {super.key, this.size, this.color, this.semanticLabel});

  /// Path from [AppIcons].
  final String asset;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final boxSize = size ?? theme.size ?? AppSizes.iconMd;
    final iconColor = color ?? theme.color ?? DefaultTextStyle.of(context).style.color;
    // The line icons fill their whole 14 px grid; Material glyphs leave a
    // margin. Drawing slightly smaller keeps the same visual weight.
    final glyph = boxSize * AppSizes.iconGlyphScale;

    return Semantics(
      label: semanticLabel,
      excludeSemantics: semanticLabel == null,
      child: SizedBox.square(
        dimension: boxSize,
        child: Center(
          child: SvgPicture.asset(
            asset,
            width: glyph,
            height: glyph,
            colorFilter: iconColor == null ? null : ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
