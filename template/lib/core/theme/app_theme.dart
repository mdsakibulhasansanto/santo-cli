import 'package:flutter/material.dart';

import '../constants/app_icons.dart';
import '../constants/app_sizes.dart';
import '../widgets/app_icon.dart';
import 'app_colors.dart';
import 'app_text.dart';
import 'theme_config.dart';

/// Builds the light and dark [ThemeData] from [ThemeConfig]. To restyle the
/// app, change [ThemeConfig], not this file.
abstract final class AppTheme {
  static ThemeData get light => build(ThemeConfig.lightColors, Brightness.light);
  static ThemeData get dark => build(ThemeConfig.darkColors, Brightness.dark);

  static ThemeData build(AppColors c, Brightness brightness) {
    final t = AppText.from(c);
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.brand,
      onPrimary: c.onBrand,
      primaryContainer: c.brandSoft,
      onPrimaryContainer: c.ink,
      secondary: c.accent,
      onSecondary: c.onAccent,
      secondaryContainer: c.accentSoft,
      onSecondaryContainer: c.ink,
      tertiary: c.info,
      onTertiary: c.onBrand,
      error: c.error,
      onError: c.onBrand,
      surface: c.surface,
      onSurface: c.ink,
      onSurfaceVariant: c.muted,
      surfaceContainerLowest: c.surface,
      surfaceContainerLow: c.surface,
      surfaceContainer: c.surface,
      surfaceContainerHigh: c.surfaceAlt,
      surfaceContainerHighest: c.surfaceAlt,
      outline: c.line,
      outlineVariant: c.line,
      shadow: c.shadow,
      inverseSurface: c.ink,
      onInverseSurface: c.bg,
      inversePrimary: c.brandInk,
    );

    final small = BorderRadius.circular(ThemeConfig.radiusSmall);
    final button = BorderRadius.circular(ThemeConfig.radius);
    final large = BorderRadius.circular(ThemeConfig.radiusLarge);
    final feature = BorderRadius.circular(ThemeConfig.radiusFeature);
    OutlineInputBorder inputBorder(Color color, [double width = AppSizes.borderWidth]) =>
        OutlineInputBorder(
          borderRadius: button,
          borderSide: BorderSide(color: color, width: width),
        );
    const buttonSize = Size.fromHeight(AppSizes.buttonHeight);

    // Material widgets (ListTile, TextField, dialogs) read these slots.
    final textTheme = TextTheme(
      displayLarge: t.display,
      headlineMedium: t.headline,
      headlineSmall: t.title,
      titleLarge: t.title,
      titleMedium: t.subtitle,
      titleSmall: t.label,
      bodyLarge: t.bodyLarge,
      bodyMedium: t.body,
      bodySmall: t.caption,
      labelLarge: t.button,
      labelMedium: t.label,
      labelSmall: t.navLabel,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.bg,
      canvasColor: c.bg,
      textTheme: textTheme,
      fontFamily: AppFonts.family,
      fontFamilyFallback: AppFonts.fallback,
      extensions: [c, t],
      // App bar back / close buttons use the design-system icons too.
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (_) => const AppIcon(AppIcons.chevronLeft, size: AppSizes.backIcon),
        closeButtonIconBuilder: (_) => const AppIcon(AppIcons.close),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.bg,
        foregroundColor: c.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: t.subtitle,
        iconTheme: IconThemeData(color: c.ink),
      ),
      cardTheme: CardThemeData(
        color: c.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: large,
          side: BorderSide(color: c.line),
        ),
      ),
      dividerTheme: DividerThemeData(color: c.line, thickness: AppSizes.borderWidth),
      iconTheme: IconThemeData(color: c.muted, size: AppSizes.iconMd),
      listTileTheme: ListTileThemeData(
        iconColor: c.brandInk,
        textColor: c.ink,
        titleTextStyle: t.subtitle,
        subtitleTextStyle: t.caption,
        shape: RoundedRectangleBorder(borderRadius: small),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        border: inputBorder(c.line),
        enabledBorder: inputBorder(c.line),
        focusedBorder: inputBorder(c.brandDeep, 1.6),
        errorBorder: inputBorder(c.error),
        focusedErrorBorder: inputBorder(c.error, 1.6),
        labelStyle: t.body.tinted(c.muted),
        floatingLabelStyle: t.label.tinted(c.brandInk),
        hintStyle: t.body.tinted(c.hint),
        helperStyle: t.caption,
        errorStyle: t.caption.tinted(c.error),
        prefixIconColor: c.muted,
        suffixIconColor: c.muted,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.md),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(buttonSize),
          elevation: const WidgetStatePropertyAll(0),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: button)),
          textStyle: WidgetStatePropertyAll(t.button),
          backgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.disabled) ? c.line : c.brand,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.disabled) ? c.muted : c.onBrand,
          ),
          overlayColor: WidgetStatePropertyAll(
            c.onBrand.withValues(alpha: ThemeConfig.pressedOpacity),
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          backgroundColor: c.ink,
          foregroundColor: c.bg,
          textStyle: t.button,
          shape: RoundedRectangleBorder(borderRadius: button),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.ink,
          minimumSize: buttonSize,
          textStyle: t.button,
          side: BorderSide(color: c.ink),
          shape: RoundedRectangleBorder(borderRadius: button),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.brandInk,
          textStyle: t.button,
          shape: RoundedRectangleBorder(borderRadius: button),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(style: IconButton.styleFrom(foregroundColor: c.ink)),
      chipTheme: ChipThemeData(
        backgroundColor: c.surface,
        selectedColor: c.ink,
        checkmarkColor: c.bg,
        side: BorderSide(color: c.line),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusFull)),
        labelStyle: t.label.tinted(c.ink),
        secondaryLabelStyle: t.label.tinted(c.bg),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.brand,
        linearTrackColor: c.line,
        circularTrackColor: c.line,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: c.ink,
        unselectedLabelColor: c.muted,
        labelStyle: t.label,
        unselectedLabelStyle: t.label,
        indicatorColor: c.brand,
        dividerColor: c.line,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: feature),
        titleTextStyle: t.title,
        contentTextStyle: t.body,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: c.surface,
        showDragHandle: true,
        dragHandleColor: c.line,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(ThemeConfig.radiusFeature)),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.onBrand : c.surface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.brand : c.line,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.brand : c.line,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.brand : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(c.onBrand),
        side: BorderSide(color: c.muted, width: 1.5),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.brandDeep : c.muted,
        ),
      ),
      // Yellow is too light for a cursor on white; charcoal reads better.
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.ink,
        selectionColor: c.brand.withValues(alpha: ThemeConfig.selectionOpacity),
        selectionHandleColor: c.brandDeep,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: c.brand,
        headerForegroundColor: c.onBrand,
        todayBorder: BorderSide(color: c.brandDeep),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.ink,
        contentTextStyle: t.body.tinted(c.bg),
        actionTextColor: c.brand,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: small),
      ),
    );
  }
}
