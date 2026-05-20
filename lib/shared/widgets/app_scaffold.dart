import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../main.dart';
import 'month_selector.dart';
import 'granor_fab.dart';

const _navItems = [
  (icon: Icons.dashboard_outlined, label: 'Painel', path: '/dashboard'),
  (icon: Icons.account_balance_wallet_outlined, label: 'Contas', path: '/accounts'),
  (icon: Icons.credit_card_outlined, label: 'Cartões', path: '/credit-cards'),
  (icon: Icons.swap_horiz_outlined, label: 'Transações', path: '/transactions'),
  (icon: Icons.label_outline, label: 'Categorias', path: '/categories'),
  (icon: Icons.pie_chart_outline, label: 'Orçamentos', path: '/budgets'),
  (icon: Icons.savings_outlined, label: 'Metas', path: '/savings-goals'),
  (icon: Icons.bar_chart_outlined, label: 'Relatórios', path: '/reports'),
  (icon: Icons.settings_outlined, label: 'Configurações', path: '/settings'),
];

class AppScaffold extends ConsumerWidget {
  final Widget child;
  const AppScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1024) return _DesktopLayout(child: child);
    if (width >= 600) return _TabletLayout(child: child);
    return _MobileLayout(child: child);
  }
}

class _DesktopLayout extends ConsumerWidget {
  final Widget child;
  const _DesktopLayout({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).matchedLocation;
    final theme = Theme.of(context);
    final user = ref.watch(authStateProvider).valueOrNull;
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 240,
            color: theme.colorScheme.surfaceContainer,
            child: Column(
              children: [
                const SizedBox(height: 32),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Granor',
                    style: theme.textTheme.displayMedium
                        ?.copyWith(color: theme.colorScheme.primary),
                  ),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView(
                    children: _navItems.map((item) {
                      final selected = location.startsWith(item.path);
                      return ListTile(
                        leading: Icon(item.icon,
                            color: selected
                                ? theme.colorScheme.primary
                                : null),
                        title: Text(
                          item.label,
                          style: TextStyle(
                            color: selected
                                ? theme.colorScheme.primary
                                : null,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                        selected: selected,
                        onTap: () => context.go(item.path),
                      );
                    }).toList(),
                  ),
                ),
                if (user != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: user.photoUrl != null
                              ? NetworkImage(user.photoUrl!)
                              : null,
                          child: user.photoUrl == null
                              ? const Icon(Icons.person)
                              : null,
                          radius: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            user.email ?? '',
                            style: theme.textTheme.bodyMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.logout, size: 18),
                          onPressed: () =>
                              ref.read(authRepositoryProvider).signOut(),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Scaffold(
              body: Column(
                children: [
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Expanded(child: MonthSelector()),
                      Consumer(
                        builder: (context, ref, _) {
                          final mode = ref.watch(themeModeProvider);
                          final isDark = mode == ThemeMode.dark ||
                              (mode == ThemeMode.system &&
                                  MediaQuery.platformBrightnessOf(context) ==
                                      Brightness.dark);
                          return IconButton(
                            icon: Icon(isDark
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode_outlined),
                            onPressed: () => ref
                                .read(themeModeProvider.notifier)
                                .state = isDark
                                ? ThemeMode.light
                                : ThemeMode.dark,
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(child: child),
                ],
              ),
              floatingActionButton: const GranorFab(),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabletLayout extends ConsumerWidget {
  final Widget child;
  const _TabletLayout({required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).matchedLocation;
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _navItems
                .indexWhere((i) => location.startsWith(i.path))
                .clamp(0, _navItems.length - 1),
            onDestinationSelected: (i) => context.go(_navItems[i].path),
            destinations: _navItems
                .map((i) => NavigationRailDestination(
                      icon: Icon(i.icon),
                      label: Text(i.label),
                    ))
                .toList(),
          ),
          Expanded(
            child: Scaffold(
              body: child,
              floatingActionButton: const GranorFab(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final Widget child;
  const _MobileLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: const MonthSelector(),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: Text(
                'Granor',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            ..._navItems.map(
              (i) => ListTile(
                leading: Icon(i.icon),
                title: Text(i.label),
                onTap: () {
                  Navigator.pop(context);
                  context.go(i.path);
                },
              ),
            ),
          ],
        ),
      ),
      body: child,
      floatingActionButton: const GranorFab(),
    );
  }
}
