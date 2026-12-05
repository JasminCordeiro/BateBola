# Componentes comuns (front-end)

Ficam em `lib/core/widgets/` e valem para todas as telas. Antes de criar um
widget novo, veja se já existe um aqui. Cores e espaçamentos vêm de
`lib/core/theme/` (nunca use valores soltos nas telas).

## Guia visual (T63)

Cores, fontes, espaçamentos e raios seguem as variáveis e os estilos de texto
do arquivo **Bate Bola** no Figma.

- `AppColors` (`app_colors.dart`): cada cor traz o nome do token do Figma.
  Principal: `primary` (`#0286BE`, Primary/700); texto: `textPrimary`
  (`#212121`), `textSecondary` (`#616161`), `textHint` (`#9E9E9E`).
- `AppTypography` (`app_typography.dart`): fonte **Montserrat** em todo o app e
  **Montserrat Alternates** no logo (`AppTypography.logo`) e no título grande
  de página (`AppTypography.pageTitle`). Use os estilos do tema
  (`Theme.of(context).textTheme`); a tabela de correspondência com o Figma está
  no próprio arquivo.
- `AppSpacing` (`app_spacing.dart`): espaçamentos de 4 a 48 e raios `radiusSm`
  (8), `radius` (12) e `radiusLg` (16).
- As fontes ficam em `assets/fonts/` (licença OFL em `assets/fonts/OFL.txt`).

| Componente | Arquivo | Uso |
| --- | --- | --- |
| `AppPrimaryButton`, `AppSecondaryButton` | `app_buttons.dart` | Botões da tela |
| `AppTextField` | `app_text_field.dart` | Campo de texto com rótulo e asterisco de obrigatório |
| `AppPhoneField` | `app_phone_field.dart` | Celular com DDD, máscara `(00) 00000-0000` |
| `AppDateField` | `app_date_field.dart` | Campo que abre o seletor de data, em português (exibe dd/MM/aaaa) |
| `LoadingView` | `state_views.dart` | Estado de carregamento |
| `ErrorView` | `state_views.dart` | Estado de erro, com botão "Tentar novamente" (`onRetry`) |
| `EmptyView` | `state_views.dart` | Estado vazio, com ação opcional |
| `PageBody` | `lib/core/layout/page_body.dart` | Corpo de página com largura máxima e rolagem |

## Validadores e formatação

- `Validators.required`, `Validators.phone` e `Validators.onlyDigits` em `lib/core/utils/validators.dart`.
- Para guardar o telefone padronizado, use `Validators.onlyDigits(controller.text)`.
- `Formatters.date` e `Formatters.dateLong` em `lib/core/utils/formatters.dart`.
- `hojeEmBrasilia()` em `lib/core/utils/data_hora.dart`. Veja `docs/idioma-e-datas.md`.