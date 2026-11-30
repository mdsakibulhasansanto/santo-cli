import 'package:flutter/material.dart';

import 'theme_config.dart';

/// The app's colours for one theme (light or dark). The values are set in
/// [ThemeConfig]; screens read them as `context.colors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.bg,
    required this.surface,
    required this.surfaceAlt,
    required this.ink,
    required this.muted,
    required this.hint,
    required this.line,
    required this.brand,
    required this.brandDeep,
    required this.brandSoft,
    required this.brandInk,
    required this.onBrand,
    required this.accent,
    required this.accentSoft,
    required this.accentInk,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.shadow,
  });

  /// Page background.
  final Color bg;

  /// Cards, sheets and the bottom bar.
  final Color surface;

  /// Input fills, selected rows, headers inside cards.
  final Color surfaceAlt;

  /// Main text (charcoal).
  final Color ink;

  /// Secondary text.
  final Color muted;

  /// Hints, empty states, inactive icons.
  final Color hint;

  /// Borders and dividers.
  final Color line;

  /// Primary colour (brand yellow): buttons, header, selected states.
  final Color brand;

  /// Darker yellow for gradients and pressed states.
  final Color brandDeep;

  /// Light yellow tint behind icons and selected chips.
  final Color brandSoft;

  /// Brand colour dark enough for text and icons on white.
  final Color brandInk;

  /// Text and icons on [brand] (charcoal).
  final Color onBrand;

  /// Small highlights only (red): badges, offers.
  final Color accent;

  /// Light red tint.
  final Color accentSoft;

  /// Red that is dark enough for small text.
  final Color accentInk;

  /// Text and icons on [accent].
  final Color onAccent;

  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  /// Soft shadows (bottom bar, raised button).
  final Color shadow;

  /// Values live in [ThemeConfig]; change them there.
  static const light = ThemeConfig.lightColors;
  static const dark = ThemeConfig.darkColors;

  List<Color> get _all => [
    bg,
    surface,
    surfaceAlt,
    ink,
    muted,
    hint,
    line,
    brand,
    brandDeep,
    brandSoft,
    brandInk,
    onBrand,
    accent,
    accentSoft,
    accentInk,
    onAccent,
    success,
    warning,
    error,
    info,
    shadow,
  ];

  static AppColors _fromList(List<Color> v) => AppColors(
    bg: v[0],
    surface: v[1],
    surfaceAlt: v[2],
    ink: v[3],
    muted: v[4],
    hint: v[5],
    line: v[6],
    brand: v[7],
    brandDeep: v[8],
    brandSoft: v[9],
    brandInk: v[10],
    onBrand: v[11],
    accent: v[12],
    accentSoft: v[13],
    accentInk: v[14],
    onAccent: v[15],
    success: v[16],
    warning: v[17],
    error: v[18],
    info: v[19],
    shadow: v[20],
  );

  /// Themes are swapped whole; single colours are changed in [ThemeConfig].
  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    final a = _all;
    final b = other._all;
    return _fromList([for (var i = 0; i < a.length; i++) Color.lerp(a[i], b[i], t)!]);
  }
}

extension AppColorsX on BuildContext {
  /// The current theme's colours, e.g. `context.colors.brand`.
  AppColors get colors => Theme.of(this).extension<AppColors>() ?? AppColors.light;
}
