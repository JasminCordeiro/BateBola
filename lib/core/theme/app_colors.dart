import 'package:material_ui/material_ui.dart';

/// Cores do app, tiradas das variáveis do guia visual no Figma
/// (arquivo "Bate Bola", T63). O nome do token no Figma vem no comentário.
class AppColors {
  AppColors._();

  // Marca
  /// Primary/700: botões, links e itens selecionados.
  static const primary = Color(0xFF0286BE);

  /// Primary/800: item selecionado em grupos (ex.: "Hoje" / "Amanhã").
  static const primaryDark = Color(0xFF0275AA);

  /// Primary/400: borda no estado hover.
  static const primaryHover = Color(0xFF34B3E3);

  /// Primary/50: fundo de destaque (ex.: caixa "Seu horário").
  static const primaryLight = Color(0xFFE1F5FB);

  /// Primary/900: texto sobre [primaryLight].
  static const onPrimaryLight = Color(0xFF005689);

  /// Overlay/Primary/100: Primary/500 com 10% de opacidade.
  static const primaryOverlay = Color(0x1A16A6DF);

  /// Secondary/500: avatar e detalhes secundários.
  static const secondary = Color(0xFF2D90FF);

  static const onPrimary = Colors.white;

  // Identidade (logo e rodapé)
  /// Azul do texto do logo "Bate Bola".
  static const logo = Color(0xFF3576E8);

  /// Amarelo da bolinha de tênis do logo.
  static const ball = Color(0xFFDBE64C);

  /// Azul-marinho do rodapé.
  static const navy = Color(0xFF061C38);

  /// Laranja do saibro da quadra no rodapé.
  static const clay = Color(0xFFE84910);

  // Neutros
  /// Neutral/50.
  static const background = Colors.white;

  /// Neutral/150: fundo de cartões e áreas destacadas.
  static const surface = Color(0xFFF5F5F5);

  /// Overlay/Dark/50: Neutral/900 com 5% de opacidade (desabilitado, fundo
  /// de grupos de botões).
  static const surfaceMuted = Color(0x0D212121);

  /// Neutral/50: fundo dos campos de texto.
  static const inputFill = Colors.white;

  /// Stroke/Neutral/Neutral 150: borda de campos e cartões.
  static const border = Color(0xFFF5F5F5);

  /// Neutral/300: divisórias.
  static const divider = Color(0xFFE0E0E0);

  /// Text/Neutral/Neutral 900: texto principal.
  static const textPrimary = Color(0xFF212121);

  /// Text/Neutral/Neutral 950: rótulos e títulos fortes.
  static const textStrong = Color(0xFF1A1A1A);

  /// Text/Neutral/Neutral 700: texto de apoio.
  static const textSecondary = Color(0xFF616161);

  /// Text/Neutral/Neutral 500: placeholder e texto desabilitado.
  static const textHint = Color(0xFF9E9E9E);

  // Estados
  /// Danger/700: erro e asterisco de campo obrigatório.
  static const required = Color(0xFFD32F2F);
  static const danger = required;

  /// Danger/50.
  static const dangerLight = Color(0xFFFFEBEE);

  /// Sucess/500.
  static const success = Color(0xFF4CAF50);

  /// Sucess/50.
  static const successLight = Color(0xFFE8F5E9);

  /// Warning/400.
  static const warning = Color(0xFFFFCA28);

  /// Warning/50.
  static const warningLight = Color(0xFFFFF8E1);

  /// Info/500.
  static const info = Color(0xFF0086FF);
}
