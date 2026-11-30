import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_icon.dart';
import 'app_button.dart';

/// Empty screen: an icon on a soft yellow circle, a short line and one
/// action button.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.icon = AppIcons.box,
    this.actionLabel,
    this.onAction,
  });

  final String title;

  /// SVG from [AppIcons].
  final String icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final label = actionLabel;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: AppSizes.emptyArtHeight,
          height: AppSizes.emptyArtHeight,
          decoration: BoxDecoration(color: context.colors.brandSoft, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: AppIcon(icon, size: AppSizes.iconXl, color: context.colors.brandInk),
        ),
        const SizedBox(height: AppSizes.lg),
        Text(title, style: context.text.subtitle, textAlign: TextAlign.center),
        if (label != null) ...[
          const SizedBox(height: AppSizes.lg),
          SizedBox(
            width: AppSizes.emptyButtonWidth,
            child: AppButton(label: label, onPressed: onAction),
          ),
        ],
      ],
    );
  }
}
