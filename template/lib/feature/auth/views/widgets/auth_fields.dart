import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_icon.dart';

/// Rules for the local login form.
abstract final class AuthRules {
  static const int passwordMinLength = 6;
  static const int nameMaxLength = 60;
}

/// Icons only the auth screens use (the SVGs sit in assets/icons).
abstract final class AuthIcons {
  static const String eye = 'assets/icons/eye.svg';
  static const String eyeOff = 'assets/icons/eye_off.svg';
}

/// Form validators that return translated messages.
abstract final class AuthValidators {
  static String? name(BuildContext context, String? value) =>
      (value ?? '').trim().isEmpty ? context.l10n.errorNameRequired : null;

  static String? phone(BuildContext context, String? value) =>
      Validators.isValidPhone(value ?? '') ? null : context.l10n.errorPhoneInvalid;

  static String? password(BuildContext context, String? value) =>
      (value ?? '').length < AuthRules.passwordMinLength
      ? context.l10n.errorPasswordShort(AuthRules.passwordMinLength)
      : null;
}

class NameField extends StatelessWidget {
  const NameField({super.key, required this.controller, this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    onChanged: onChanged,
    textCapitalization: TextCapitalization.words,
    textInputAction: TextInputAction.next,
    autofillHints: const [AutofillHints.name],
    maxLength: AuthRules.nameMaxLength,
    validator: (v) => AuthValidators.name(context, v),
    decoration: InputDecoration(
      labelText: context.l10n.nameLabel,
      prefixIcon: const AppIcon(AppIcons.user),
      counterText: '',
    ),
  );
}

class PhoneField extends StatelessWidget {
  const PhoneField({super.key, required this.controller, this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    onChanged: onChanged,
    keyboardType: TextInputType.phone,
    textInputAction: TextInputAction.next,
    autofillHints: const [AutofillHints.telephoneNumberNational],
    maxLength: AppConfig.phoneLength,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    validator: (v) => AuthValidators.phone(context, v),
    decoration: InputDecoration(
      labelText: context.l10n.phoneLabel,
      hintText: context.l10n.phoneHint,
      prefixIcon: const AppIcon(AppIcons.phone),
      counterText: '',
    ),
  );
}

/// Password with a show / hide eye button.
class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.controller,
    this.label,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.isLast = false,
  });

  final TextEditingController controller;

  /// Defaults to "Password".
  final String? label;

  /// Defaults to the minimum-length check.
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Last field of the form: the keyboard shows "done" and submits.
  final bool isLast;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextFormField(
      controller: widget.controller,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      obscureText: _hidden,
      enableSuggestions: false,
      autocorrect: false,
      textInputAction: widget.isLast ? TextInputAction.done : TextInputAction.next,
      autofillHints: const [AutofillHints.password],
      validator: widget.validator ?? (v) => AuthValidators.password(context, v),
      decoration: InputDecoration(
        labelText: widget.label ?? l10n.passwordLabel,
        prefixIcon: const AppIcon(AppIcons.lock),
        suffixIcon: IconButton(
          tooltip: _hidden ? l10n.showPassword : l10n.hidePassword,
          onPressed: () => setState(() => _hidden = !_hidden),
          icon: AppIcon(_hidden ? AuthIcons.eye : AuthIcons.eyeOff),
        ),
      ),
    );
  }
}
