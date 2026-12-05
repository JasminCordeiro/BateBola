import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../versao.dart';
import 'breakpoints.dart';

/// Item do menu de navegação.
class NavItem {
  const NavItem({required this.label, required this.path, required this.icon});

  final String label;
  final String path;
  final IconData icon;
}

/// Estrutura de página com menu responsivo: links no topo a partir de
/// [Breakpoints.desktop] e gaveta lateral abaixo disso.
class ResponsiveScaffold extends StatelessWidget {
  const ResponsiveScaffold({
    super.key,
    required this.items,
    required this.currentPath,
    required this.homePath,
    required this.child,
    this.onSair,
  });

  final List<NavItem> items;
  final String currentPath;
  final String homePath;
  final Widget child;

  /// Quando informado, mostra o botão "Sair" (área do proprietário).
  final VoidCallback? onSair;

  bool _isSelected(NavItem item) =>
      currentPath == item.path || currentPath.startsWith('${item.path}/');

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= Breakpoints.desktop;

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: isDesktop
                ? null
                : Builder(
                    builder: (menuContext) => IconButton(
                      key: const Key('menu-button'),
                      icon: const Icon(Icons.menu),
                      tooltip: 'Menu',
                      onPressed: () => Scaffold.of(menuContext).openDrawer(),
                    ),
                  ),
            title: InkWell(
              onTap: () => context.go(homePath),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.sports_tennis, color: AppColors.ball),
                  SizedBox(width: AppSpacing.sm),
                  Text('BateBola', style: AppTypography.logo),
                ],
              ),
            ),
            actions: isDesktop
                ? [
                    for (final item in items)
                      _TopNavButton(
                        item: item,
                        selected: _isSelected(item),
                        onPressed: () => context.go(item.path),
                      ),
                    if (onSair != null)
                      TextButton.icon(
                        key: const Key('sair'),
                        onPressed: onSair,
                        icon: const Icon(Icons.logout),
                        label: const Text('Sair'),
                      ),
                    const SizedBox(width: AppSpacing.md),
                  ]
                : null,
          ),
          drawer: isDesktop
              ? null
              : Drawer(
                  child: SafeArea(
                    child: ListView(
                      children: [
                        for (final item in items)
                          ListTile(
                            key: ValueKey('drawer:${item.path}'),
                            leading: Icon(item.icon),
                            title: Text(item.label),
                            selected: _isSelected(item),
                            onTap: () {
                              Navigator.of(context).pop();
                              context.go(item.path);
                            },
                          ),
                        if (onSair != null)
                          ListTile(
                            key: const Key('drawer:sair'),
                            leading: const Icon(Icons.logout),
                            title: const Text('Sair'),
                            onTap: () {
                              Navigator.of(context).pop();
                              onSair!();
                            },
                          ),
                      ],
                    ),
                  ),
                ),
          body: child,
          bottomNavigationBar: const _RodapeVersao(),
        );
      },
    );
  }
}

class _TopNavButton extends StatelessWidget {
  const _TopNavButton({
    required this.item,
    required this.selected,
    required this.onPressed,
  });

  final NavItem item;
  final bool selected;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      key: ValueKey('nav:${item.path}'),
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: selected ? AppColors.primary : AppColors.textSecondary,
        textStyle: AppTypography.textTheme.labelLarge?.copyWith(
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      child: Text(item.label),
    );
  }
}

/// Rodapé com a versão publicada, para saber o que está no ar.
class _RodapeVersao extends StatelessWidget {
  const _RodapeVersao();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Text(
          rotuloVersao(),
          key: const Key('rodape-versao'),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
