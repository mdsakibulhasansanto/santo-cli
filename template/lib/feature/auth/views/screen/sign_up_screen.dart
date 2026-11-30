import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/router/route_paths.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../riverpod/auth_notifier.dart';
import '../widgets/auth_fields.dart';
import '../widgets/auth_scaffold.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _phone, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    // On success the router sends the user to Home.
    await ref
        .read(authProvider.notifier)
        .signUp(name: _name.text, phone: _phone.text, password: _password.text);
  }

  void _clearFailure(String _) => ref.read(authProvider.notifier).clearFailure();

  void _goToSignIn() {
    ref.read(authProvider.notifier).clearFailure();
    context.goNamed(RouteNames.login);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final auth = ref.watch(authProvider);

    return AuthScaffold(
      title: l10n.signUpTitle,
      subtitle: l10n.signUpSubtitle,
      failure: auth.failure,
      onBack: _goToSignIn,
      form: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              NameField(controller: _name, onChanged: _clearFailure),
              const SizedBox(height: AppSizes.lg),
              PhoneField(controller: _phone, onChanged: _clearFailure),
              const SizedBox(height: AppSizes.lg),
              PasswordField(controller: _password, onChanged: _clearFailure),
              const SizedBox(height: AppSizes.lg),
              PasswordField(
                controller: _confirm,
                label: l10n.confirmPasswordLabel,
                validator: (v) => v == _password.text ? null : l10n.errorPasswordMismatch,
                onSubmitted: (_) => _submit(),
                isLast: true,
              ),
              const SizedBox(height: AppSizes.xl),
              AppButton(label: l10n.signUpButton, isLoading: auth.isLoading, onPressed: _submit),
            ],
          ),
        ),
      ),
      footer: AuthFooterLink(
        question: l10n.haveAccount,
        action: l10n.signInInstead,
        onTap: _goToSignIn,
      ),
    );
  }
}
