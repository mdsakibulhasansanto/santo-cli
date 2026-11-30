import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/auth_hero.dart';
import '../../model/auth_failure.dart';
import '../../../../core/utils/context_extensions.dart';

/// Shared layout of the sign in and sign up screens: the yellow hero on
/// top, a title, the form, and a footer link.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.form,
    required this.footer,
    this.failure,
    this.onBack,
  });

  final String title;
  final String subtitle;
  final Widget form;
  final Widget footer;
  final AuthFailure? failure;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final failure = this.failure;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthHero(onBack: onBack),
          Expanded(
            child: SafeArea(
              top: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSizes.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(title, style: context.text.headline),
                    const SizedBox(height: AppSizes.xs),
                    Text(subtitle, style: context.text.bodyMuted),
                    const SizedBox(height: AppSizes.xl),
                    if (failure != null) ...[
                      _FailureBanner(failure),
                      const SizedBox(height: AppSizes.lg),
                    ],
                    form,
                    const SizedBox(height: AppSizes.lg),
                    footer,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FailureBanner extends StatelessWidget {
  const _FailureBanner(this.failure);

  final AuthFailure failure;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: c.accentSoft,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      ),
      child: Text(
        switch (failure) {
          AuthFailure.phoneTaken => l10n.errorPhoneTaken,
          AuthFailure.invalidCredentials => l10n.errorInvalidCredentials,
        },
        style: context.text.body.tinted(c.error),
      ),
    );
  }
}

/// "New here? Create an account" style line under the form.
class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.question,
    required this.action,
    required this.onTap,
  });

  final String question;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text(question, style: context.text.bodyMuted),
      TextButton(onPressed: onTap, child: Text(action)),
    ],
  );
}
