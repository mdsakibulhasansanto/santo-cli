import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import 'app_colors.dart';
import 'app_text.dart';

/// THE place to restyle the app. Change a value here and every screen
/// follows: the font, every text style and every colour, for both themes.
/// Screens never hard-code these; they read `context.colors` and
/// `context.text`.
///
/// Brand: "AmarBazar". Yellow (brand), charcoal (ink, and text on yellow)
/// and a touch of red for small highlights (accent).
abstract final class ThemeConfig {
  // ------------------------------------------------------------- fonts
  // One font family for the whole app: Plus Jakarta Sans. It has no Bangla
  // letters, so Bangla text falls back to Hind Siliguri, which matches it.

  /// English text, numbers, buttons, everything.
  static const fontFamily = 'Plus Jakarta Sans';

  /// Used for Bangla letters, which [fontFamily] does not have.
  static const banglaFont = 'Hind Siliguri';

  // ------------------------------------------------------------ corners
  // Spacing and sizes live in [AppSizes]; corners are listed here too so
  // the theme reads in one place.

  static const radiusSmall = AppSizes.radiusSm;
  static const radius = AppSizes.radiusMd;
  static const radiusLarge = AppSizes.radiusLg;
  static const radiusFeature = AppSizes.radiusXl;

  /// Dark veil over the photo while it uploads.
  static const uploadVeilOpacity = 0.45;

  /// Highlight behind selected text.
  static const selectionOpacity = 0.4;

  /// Slider dots inside the promo banners: white, the idle ones see-through.
  static const bannerDot = Color(0xFFFFFFFF);
  static const bannerDotIdleOpacity = 0.5;

  /// Overlay on pressed buttons.
  static const pressedOpacity = 0.08;

  // -------------------------------------------------------- text styles
  // One line per style: size, then weight, line height, letter spacing
  // and colour. Screens use them as `context.text.<name>`.
  // No negative letter spacing: it breaks joined Bangla letters.

  static const textStyles = <TextRole, TextSpec>{
    // Headings.
    TextRole.display: TextSpec(30, weight: FontWeight.w800, height: 1.15),
    TextRole.headline: TextSpec(24, weight: FontWeight.w800, height: 1.2),
    TextRole.title: TextSpec(20, weight: FontWeight.w700, height: 1.25),
    TextRole.subtitle: TextSpec(16, weight: FontWeight.w600, height: 1.3),

    // Reading text.
    TextRole.bodyLarge: TextSpec(15, height: 1.5),
    TextRole.bodyLargeMuted: TextSpec(15, height: 1.5, tone: TextTone.muted),
    TextRole.body: TextSpec(14, height: 1.45),
    TextRole.bodyMuted: TextSpec(14, height: 1.45, tone: TextTone.muted),
    TextRole.caption: TextSpec(12.5, height: 1.4, tone: TextTone.muted),

    // Labels and small headings.
    TextRole.label: TextSpec(12.5, weight: FontWeight.w600),
    TextRole.button: TextSpec(15, weight: FontWeight.w700, letterSpacing: 0.2),
    TextRole.navLabel: TextSpec(
      11,
      weight: FontWeight.w600,
      letterSpacing: 0.2,
      tone: TextTone.muted,
    ),
    TextRole.overline: TextSpec(
      11,
      weight: FontWeight.w700,
      letterSpacing: 1.4,
      tone: TextTone.muted,
    ),

    // Money and codes. Numbers line up (tabular figures).
    TextRole.price: TextSpec(20, weight: FontWeight.w800, tone: TextTone.brand, figures: true),
    TextRole.figure: TextSpec(16, weight: FontWeight.w700, figures: true),
    TextRole.otp: TextSpec(26, weight: FontWeight.w800, letterSpacing: 12, figures: true),
  };

  // --------------------------------------------------------- light theme

  static const lightColors = AppColors(
    bg: Color(0xFFFAF8F4),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFF3EFE7),
    ink: Color(0xFF1C1B19),
    muted: Color(0xFF6B665E),
    hint: Color(0xFFA39D93),
    line: Color(0xFFE7E1D6),
    brand: Color(0xFFF6C400),
    brandDeep: Color(0xFFE3AA00),
    brandSoft: Color(0xFFFFF4C7),
    brandInk: Color(0xFF7A5A00),
    onBrand: Color(0xFF1C1B19),
    accent: Color(0xFFC8401F),
    accentSoft: Color(0xFFFCE8E1),
    accentInk: Color(0xFFC8401F),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF1E8A4C),
    warning: Color(0xFFD98A00),
    error: Color(0xFFB3261E),
    info: Color(0xFF1F6FB2),
    shadow: Color(0x1A1C1B19),
  );

  // ---------------------------------------------------------- dark theme

  static const darkColors = AppColors(
    bg: Color(0xFF121110),
    surface: Color(0xFF1C1A18),
    surfaceAlt: Color(0xFF26231F),
    ink: Color(0xFFF4F1EB),
    muted: Color(0xFFB5AEA3),
    hint: Color(0xFF7D776E),
    line: Color(0xFF36322C),
    brand: Color(0xFFFFD23F),
    brandDeep: Color(0xFFF2B705),
    brandSoft: Color(0xFF3A3010),
    brandInk: Color(0xFFFFD23F),
    onBrand: Color(0xFF1C1B19),
    accent: Color(0xFFFF7A50),
    accentSoft: Color(0xFF3A2118),
    accentInk: Color(0xFFFF7A50),
    onAccent: Color(0xFF1B0E08),
    success: Color(0xFF5CC98A),
    warning: Color(0xFFF4B740),
    error: Color(0xFFFF8A80),
    info: Color(0xFF7FB8F0),
    shadow: Color(0x66000000),
  );
}
