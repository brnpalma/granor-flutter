import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class AppTheme {
  static ThemeData get dark => _build(
        brightness: Brightness.dark,
        surface: AppColors.darkSurface,
        surfaceContainer: AppColors.darkSurfaceContainer,
        surfaceContainerHigh: AppColors.darkSurfaceContainerHigh,
        primary: AppColors.darkPrimary,
        onSurface: AppColors.darkOnSurface,
        onSurfaceVariant: AppColors.darkOnSurfaceVariant,
      );

  static ThemeData get light => _build(
        brightness: Brightness.light,
        surface: AppColors.lightSurface,
        surfaceContainer: AppColors.lightSurfaceContainer,
        surfaceContainerHigh: AppColors.lightSurfaceContainerHigh,
        primary: AppColors.lightPrimary,
        onSurface: AppColors.lightOnSurface,
        onSurfaceVariant: AppColors.lightOnSurfaceVariant,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color surface,
    required Color surfaceContainer,
    required Color surfaceContainerHigh,
    required Color primary,
    required Color onSurface,
    required Color onSurfaceVariant,
  }) =>
      ThemeData(
        useMaterial3: true,
        brightness: brightness,
        colorScheme: ColorScheme(
          brightness: brightness,
          primary: primary,
          onPrimary: brightness == Brightness.dark
              ? AppColors.darkSurface
              : Colors.white,
          secondary: primary,
          onSecondary: Colors.white,
          surface: surface,
          onSurface: onSurface,
          error: brightness == Brightness.dark
              ? AppColors.expenseDark
              : AppColors.expenseLight,
          onError: Colors.white,
          surfaceContainerLow: surfaceContainer,
          surfaceContainer: surfaceContainer,
          surfaceContainerHigh: surfaceContainerHigh,
          onSurfaceVariant: onSurfaceVariant,
        ),
        scaffoldBackgroundColor: surface,
        cardTheme: CardTheme(
          color: surfaceContainer,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surfaceContainerHigh,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: brightness == Brightness.dark
                ? AppColors.darkSurface
                : Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            minimumSize: const Size(double.infinity, 52),
          ),
        ),
        textTheme: AppTextStyles.textTheme(onSurface, onSurfaceVariant),
        appBarTheme: AppBarTheme(
          backgroundColor: surface,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Inter',
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: onSurface,
          ),
          iconTheme: IconThemeData(color: onSurface),
        ),
      );
}
