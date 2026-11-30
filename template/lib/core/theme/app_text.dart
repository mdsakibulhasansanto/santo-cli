import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'theme_config.dart';

/// Default colour of a text style, taken from [AppColors].
enum TextTone { ink, muted, brand, accent }

/// Every named text style in the app. Sizes are set in
/// [ThemeConfig.textStyles]; screens read them as `context.text.<name>`.
enum TextRole {
  display,
  headline,
  title,
  subtitle,
  bodyLarge,
  bodyLargeMuted,
  body,
  bodyMuted,
  caption,
  label,
  button,
  navLabel,
  overline,
  price,
  figure,
  otp,
}

/// How one text style looks: size, weight, line height, letter spacing,
/// default colour and whether numbers line up in columns.
@immutable
class TextSpec {
  const TextSpec(
    this.size, {
    this.weight = FontWeight.w400,
    this.height,
    this.letterSpacing,
    this.tone = TextTone.ink,
    this.figures = false,
  });

  final double size;
  final FontWeight weight;
  final double? height;
  final double? letterSpacing;
  final TextTone tone;

  /// Tabular figures, for prices, distances and codes.
  final bool figures;
}

/// Text styles without a BuildContext. Widgets should use `context.text`.
abstract final class AppFonts {
  /// The app font with the Bangla fallback.
  static TextStyle style({
    required double size,
    Color? color,
    FontWeight weight = FontWeight.w400,
    double? height,
    double? letterSpacing,
    bool figures = false,
  }) {
    return GoogleFonts.getFont(
      ThemeConfig.fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    ).copyWith(
      fontFamilyFallback: fallback,
      fontFeatures: figures ? const [FontFeature.tabularFigures()] : null,
    );
  }

  /// Font families tried for letters the app font lacks (Bangla).
  static List<String> get fallback => [GoogleFonts.getFont(ThemeConfig.banglaFont).fontFamily!];

  /// Family name the theme sets as the default.
  static String get family => GoogleFonts.getFont(ThemeConfig.fontFamily).fontFamily!;
}

/// The app's text styles for the current theme, built from
/// [ThemeConfig.textStyles] and coloured from [AppColors].
@immutable
class AppText extends ThemeExtension<AppText> {
  const AppText._(this._styles);

  /// Builds every style in [ThemeConfig.textStyles] for [colors].
  factory AppText.from(AppColors colors) => AppText._({
    for (final role in TextRole.values) role: _build(ThemeConfig.textStyles[role]!, colors),
  });

  final Map<TextRole, TextStyle> _styles;

  static TextStyle _build(TextSpec spec, AppColors c) => AppFonts.style(
    size: spec.size,
    weight: spec.weight,
    height: spec.height,
    letterSpacing: spec.letterSpacing,
    figures: spec.figures,
    color: switch (spec.tone) {
      TextTone.ink => c.ink,
      TextTone.muted => c.muted,
      TextTone.brand => c.brandInk,
      TextTone.accent => c.accentInk,
    },
  );

  TextStyle of(TextRole role) => _styles[role]!;

  TextStyle get display => of(TextRole.display);
  TextStyle get headline => of(TextRole.headline);
  TextStyle get title => of(TextRole.title);
  TextStyle get subtitle => of(TextRole.subtitle);
  TextStyle get bodyLarge => of(TextRole.bodyLarge);
  TextStyle get bodyLargeMuted => of(TextRole.bodyLargeMuted);
  TextStyle get body => of(TextRole.body);
  TextStyle get bodyMuted => of(TextRole.bodyMuted);
  TextStyle get caption => of(TextRole.caption);
  TextStyle get label => of(TextRole.label);
  TextStyle get button => of(TextRole.button);
  TextStyle get navLabel => of(TextRole.navLabel);
  TextStyle get overline => of(TextRole.overline);
  TextStyle get price => of(TextRole.price);
  TextStyle get figure => of(TextRole.figure);
  TextStyle get otp => of(TextRole.otp);

  @override
  AppText copyWith({Map<TextRole, TextStyle>? styles}) => AppText._({..._styles, ...?styles});

  @override
  AppText lerp(ThemeExtension<AppText>? other, double t) {
    if (other is! AppText) return this;
    return AppText._({
      for (final role in TextRole.values) role: TextStyle.lerp(of(role), other.of(role), t)!,
    });
  }
}

extension AppTextX on BuildContext {
  /// The app's text styles, e.g. `context.text.caption`.
  AppText get text => Theme.of(this).extension<AppText>() ?? AppText.from(colors);
}

/// Small changes to a text style, e.g. `context.text.caption.tinted(c.error)`.
extension TextStyleTweaks on TextStyle {
  TextStyle tinted(Color color) => copyWith(color: color);
  TextStyle sized(double size) => copyWith(fontSize: size);
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);
  TextStyle get semibold => copyWith(fontWeight: FontWeight.w600);
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);
}
