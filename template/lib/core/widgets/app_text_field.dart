import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/app_icon.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.hint,
    this.label,
    this.prefixIcon,
    this.prefixText,
    this.keyboardType,
    this.maxLength,
    this.inputFormatters,
    this.onChanged,
    this.textAlign = TextAlign.start,
    this.style,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String? hint;

  /// Floating label, so a filled field still says what it is.
  final String? label;
  final String? prefixIcon;
  final String? prefixText;
  final TextInputType? keyboardType;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final TextAlign textAlign;
  final TextStyle? style;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLength: maxLength,
      inputFormatters: inputFormatters,
      onChanged: onChanged,
      textAlign: textAlign,
      style: style,
      autofocus: autofocus,
      decoration: InputDecoration(
        hintText: hint,
        labelText: label,
        prefixIcon: switch (prefixIcon) {
          final icon? => AppIcon(icon),
          null => null,
        },
        prefixText: prefixText,
        counterText: '',
      ),
    );
  }
}
