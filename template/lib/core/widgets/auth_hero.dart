import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_config.dart';
import '../constants/app_icons.dart';
import '../constants/app_sizes.dart';
import '../localization/locale_notifier.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../utils/context_extensions.dart';
import 'app_icon.dart';
import 'brand_logo.dart';

/// Yellow top panel of the welcome / login / OTP screens: logo and the
/// language switch.
class AuthHero extends ConsumerWidget {
  const AuthHero({super.key, this.onBack});

  /// Shows a back chevron instead of the logo when set.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final onBack = this.onBack;
    final isBangla = ref.watch(localeProvider).languageCode == AppConfig.banglaLocale;

    return Container(
      decoration: BoxDecoration(
        color: c.brand,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(AppSizes.heroRadius)),
      ),
      padding: EdgeInsets.fromLTRB(
        AppSizes.screenPadding,
        MediaQuery.paddingOf(context).top + AppSizes.sm,
        AppSizes.sm,
        AppSizes.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (onBack != null)
                IconButton(
                  onPressed: onBack,
                  icon: AppIcon(AppIcons.chevronLeft, size: AppSizes.backIcon, color: c.onBrand),
                )
              else
                const BrandLogo(onBrand: true),
              const Spacer(),
              // Language switch: Bangla speakers can change before logging in.
              TextButton.icon(
                onPressed: () => ref
                    .read(localeProvider.notifier)
                    .setLocale(Locale(isBangla ? AppConfig.englishLocale : AppConfig.banglaLocale)),
                icon: AppIcon(AppIcons.translate, size: AppSizes.iconSm, color: c.onBrand),
                label: Text(
                  isBangla ? context.l10n.languageEnglish : context.l10n.languageBangla,
                  style: context.text.label.tinted(c.onBrand),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
