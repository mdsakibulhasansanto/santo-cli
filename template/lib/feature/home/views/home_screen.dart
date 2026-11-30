import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/localization/locale_notifier.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/theme/theme_mode_notifier.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/brand_logo.dart';
import '../../../core/widgets/user_avatar.dart';
import '../../auth/riverpod/auth_notifier.dart';

/// Starter home: who is signed in, theme and language, and sign out.
/// Replace the body with your real home screen.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final c = context.colors;
    final user = ref.watch(authProvider).user;
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final isBangla = ref.watch(localeProvider).languageCode == AppConfig.banglaLocale;

    return Scaffold(
      appBar: AppBar(title: const BrandLogo()),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          children: [
            if (user != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.lg),
                  child: Row(
                    children: [
                      UserAvatar(name: user.name, size: AppSizes.avatarLarge),
                      const SizedBox(width: AppSizes.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.homeGreeting(user.name), style: context.text.title),
                            const SizedBox(height: AppSizes.xs),
                            Text(
                              l10n.homeSignedInAs(Validators.toLocalPhone(user.phone)),
                              style: context.text.bodyMuted,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: AppSizes.xl),
            Text(l10n.settingsTitle.toUpperCase(), style: context.text.overline),
            const SizedBox(height: AppSizes.sm),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    secondary: AppIcon(isDark ? AppIcons.moon : AppIcons.sun, color: c.brandInk),
                    title: Text(l10n.darkMode),
                    value: isDark,
                    onChanged: (on) => ref
                        .read(themeModeProvider.notifier)
                        .setMode(on ? ThemeMode.dark : ThemeMode.light),
                  ),
                  ListTile(
                    leading: AppIcon(AppIcons.translate, color: c.brandInk),
                    title: Text(l10n.language),
                    trailing: Text(
                      isBangla ? l10n.languageBangla : l10n.languageEnglish,
                      style: context.text.label,
                    ),
                    onTap: () => ref
                        .read(localeProvider.notifier)
                        .setLocale(
                          Locale(isBangla ? AppConfig.englishLocale : AppConfig.banglaLocale),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            // The router goes back to sign in once the session is gone.
            AppButton(
              label: l10n.signOut,
              isOutlined: true,
              onPressed: () => ref.read(authProvider.notifier).signOut(),
            ),
          ],
        ),
      ),
    );
  }
}
