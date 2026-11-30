import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../utils/context_extensions.dart';
import '../constants/app_icons.dart';
import '../widgets/app_icon.dart';

/// The "AmarBazar" mark: a yellow badge with a shopping bag, then the name.
/// [onBrand] is for yellow backgrounds (the splash).
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.large = false, this.onBrand = false});

  final bool large;
  final bool onBrand;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final badge = large ? AppSizes.logoBadgeLarge : AppSizes.logoBadge;
    final nameStyle = large ? context.text.display : context.text.title;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: badge,
          height: badge,
          decoration: BoxDecoration(
            color: onBrand ? c.onBrand : c.brand,
            borderRadius: BorderRadius.circular(badge * AppSizes.logoBadgeRadiusFactor),
          ),
          child: AppIcon(
            AppIcons.bag,
            size: badge * AppSizes.logoIconFactor,
            color: onBrand ? c.brand : c.onBrand,
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: context.l10n.brandFirst),
              TextSpan(
                text: context.l10n.brandSecond,
                style: TextStyle(color: onBrand ? c.onBrand : c.brandInk),
              ),
            ],
          ),
          style: nameStyle.tinted(onBrand ? c.onBrand : c.ink),
        ),
      ],
    );
  }
}
