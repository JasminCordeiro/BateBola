/// Espaçamentos e raios usados em todas as telas (variáveis Spacing/* e
/// Corner/* do Figma).
class AppSpacing {
  AppSpacing._();

  static const xs = 4.0;
  static const sm = 8.0;
  static const smd = 12.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;

  /// Corner/8: botões pequenos, chips e paginação.
  static const radiusSm = 8.0;

  /// Corner/12: campos de texto e botões.
  static const radius = 12.0;

  /// Corner/16: cartões e modais.
  static const radiusLg = 16.0;

  /// Formato pílula (avatar, barra de rolagem).
  static const radiusPill = 1000.0;
}
