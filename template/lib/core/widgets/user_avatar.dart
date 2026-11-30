import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/theme_config.dart';
import '../constants/app_icons.dart';
import '../widgets/app_icon.dart';

/// Round profile photo with a yellow ring. Shows the first letter of the
/// name (or a person icon) while the photo loads or when there is none.
/// [showEditBadge] adds a small camera badge; [isLoading] shows a spinner.
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    this.name,
    this.imageUrl,
    this.size = AppSizes.avatar,
    this.showEditBadge = false,
    this.isLoading = false,
  });

  final String? name;
  final String? imageUrl;
  final double size;
  final bool showEditBadge;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final url = imageUrl;
    final trimmed = name?.trim() ?? '';
    final initial = trimmed.isEmpty ? null : trimmed.characters.first.toUpperCase();

    final photo = Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(AppSizes.avatarRing),
      decoration: BoxDecoration(color: c.surface, shape: BoxShape.circle),
      child: CircleAvatar(
        backgroundColor: c.surfaceAlt,
        foregroundImage: url == null ? null : NetworkImage(url),
        onForegroundImageError: url == null ? null : (_, _) {},
        child: initial == null
            ? AppIcon(AppIcons.user, color: c.muted, size: size / 2)
            : Text(initial, style: context.text.subtitle.tinted(c.ink)),
      ),
    );

    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          photo,
          if (isLoading)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: c.ink.withValues(alpha: ThemeConfig.uploadVeilOpacity),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.md),
                  child: CircularProgressIndicator(strokeWidth: 2, color: c.brand),
                ),
              ),
            ),
          if (showEditBadge && !isLoading)
            Positioned(
              right: -AppSizes.xxs,
              bottom: -AppSizes.xxs,
              child: Container(
                width: AppSizes.avatarBadge,
                height: AppSizes.avatarBadge,
                decoration: BoxDecoration(
                  color: c.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.brand, width: AppSizes.avatarRing),
                  boxShadow: [BoxShadow(color: c.shadow, blurRadius: AppSizes.xs)],
                ),
                child: AppIcon(AppIcons.camera, size: AppSizes.avatarBadgeIcon, color: c.ink),
              ),
            ),
        ],
      ),
    );
  }
}
