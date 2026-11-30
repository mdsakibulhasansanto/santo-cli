// The file keeps its old name because lib/core/router/app_router.dart
// imports it. Rename together with that import when core is updated.
// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../routing/app_routes.dart';
import '../../riverpod/auth_notifier.dart';
import '../widgets/auth_fields.dart';
import '../widgets/auth_scaffold.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    // On success the router sends the user to Home.
    await ref.read(authProvider.notifier).signIn(phone: _phone.text, password: _password.text);
  }

  void _clearFailure(String _) => ref.read(authProvider.notifier).clearFailure();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final auth = ref.watch(authProvider);

    return AuthScaffold(
      title: l10n.signInTitle,
      subtitle: l10n.signInSubtitle,
      failure: auth.failure,
      form: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PhoneField(controller: _phone, onChanged: _clearFailure),
              const SizedBox(height: AppSizes.lg),
              PasswordField(
                controller: _password,
                onChanged: _clearFailure,
                onSubmitted: (_) => _submit(),
                isLast: true,
              ),
              const SizedBox(height: AppSizes.xl),
              AppButton(label: l10n.signInButton, isLoading: auth.isLoading, onPressed: _submit),
            ],
          ),
        ),
      ),
      footer: AuthFooterLink(
        question: l10n.noAccount,
        action: l10n.createOne,
        onTap: () {
          ref.read(authProvider.notifier).clearFailure();
          context.goNamed(AppRoutes.signUpName);
        },
      ),
    );
  }
}
