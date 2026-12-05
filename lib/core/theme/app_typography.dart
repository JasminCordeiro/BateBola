import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Fontes e estilos de texto do guia visual (estilos de texto do Figma).
///
/// As fontes ficam em `assets/fonts/` e são declaradas no `pubspec.yaml`.
class AppTypography {
  AppTypography._();

  /// Fonte de todo o texto da aplicação.
  static const fontFamily = 'Montserrat';

  /// Fonte do logo e dos títulos de página.
  static const fontFamilyAlternates = 'Montserrat Alternates';

  static TextStyle _style(double size, double lineHeight, FontWeight weight) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        height: lineHeight / size,
        fontWeight: weight,
        letterSpacing: 0,
        color: AppColors.textPrimary,
      );

  /// Escala do Figma mapeada nos papéis do Material 3. Nome do Figma ao lado.
  static final TextTheme textTheme = TextTheme(
    displayLarge: _style(60, 78, FontWeight.w400), // heading-4XL
    displayMedium: _style(48, 64, FontWeight.w400), // heading-XXXL
    displaySmall: _style(34, 48, FontWeight.w400), // heading-XXL
    headlineLarge: _style(34, 48, FontWeight.w700), // heading-XXL/bold
    headlineMedium: _style(24, 34, FontWeight.w700), // title-XL/bold
    headlineSmall: _style(20, 30, FontWeight.w700), // title-L/bold
    titleLarge: _style(18, 28, FontWeight.w700), // body-M/bold
    titleMedium: _style(16, 24, FontWeight.w600), // body-S/semibold
    titleSmall: _style(14, 20, FontWeight.w600), // body-XS/semibold
    bodyLarge: _style(16, 24, FontWeight.w400), // body-S/regular
    bodyMedium: _style(14, 20, FontWeight.w400), // body-XS/regular
    bodySmall: _style(12, 18, FontWeight.w400), // body-XXS/regular
    labelLarge: _style(14, 20, FontWeight.w600), // body-XS/semibold
    labelMedium: _style(12, 18, FontWeight.w600), // body-XXS/semibold
    labelSmall: _style(10, 14, FontWeight.w600), // caption-XXXS/semibold
  );

  /// Título grande de página (ex.: "Reserve uma quadra").
  static const pageTitle = TextStyle(
    fontFamily: fontFamilyAlternates,
    fontSize: 48,
    height: 64 / 48,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  /// Texto do logo "Bate Bola".
  static const logo = TextStyle(
    fontFamily: fontFamilyAlternates,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.logo,
  );
}
