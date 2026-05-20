import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/accounts/presentation/pages/accounts_page.dart';
import '../../features/credit_cards/presentation/pages/credit_cards_page.dart';
import '../../features/credit_cards/presentation/pages/credit_card_detail_page.dart';
import '../../features/transactions/presentation/pages/transactions_page.dart';
import '../../features/categories/presentation/pages/categories_page.dart';
import '../../features/budgets/presentation/pages/budgets_page.dart';
import '../../features/savings_goals/presentation/pages/savings_goals_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../shared/widgets/app_scaffold.dart';

part 'app_router.g.dart';

Page<void> _fadePage(BuildContext context, GoRouterState state, Widget child) =>
    CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 300),
      reverseTransitionDuration: const Duration(milliseconds: 300),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Outgoing page fades out in the first half via secondaryAnimation
        final outFade = Tween<double>(begin: 1.0, end: 0.0).animate(
          CurvedAnimation(
            parent: secondaryAnimation,
            curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
          ),
        );
        // Incoming page fades in during the second half of animation
        final inFade = CurvedAnimation(
          parent: animation,
          curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
        );
        return FadeTransition(
          opacity: outFade,
          child: FadeTransition(opacity: inFade, child: child),
        );
      },
    );

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final authState = ref.watch(authStateProvider);
  return GoRouter(
    initialLocation: '/dashboard',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/signup';
      if (!isLoggedIn && !isAuthRoute) return '/login';
      if (isLoggedIn && isAuthRoute) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
          path: '/login',
          pageBuilder: (c, s) => _fadePage(c, s, const LoginPage())),
      GoRoute(
          path: '/signup',
          pageBuilder: (c, s) => _fadePage(c, s, const SignupPage())),
      ShellRoute(
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
              path: '/dashboard',
              pageBuilder: (c, s) => _fadePage(c, s, const DashboardPage())),
          GoRoute(
              path: '/accounts',
              pageBuilder: (c, s) => _fadePage(c, s, const AccountsPage())),
          GoRoute(
              path: '/credit-cards',
              pageBuilder: (c, s) =>
                  _fadePage(c, s, const CreditCardsPage())),
          GoRoute(
              path: '/credit-cards/:id',
              pageBuilder: (c, s) => _fadePage(
                  c, s, CreditCardDetailPage(id: s.pathParameters['id']!))),
          GoRoute(
              path: '/transactions',
              pageBuilder: (c, s) =>
                  _fadePage(c, s, const TransactionsPage())),
          GoRoute(
              path: '/categories',
              pageBuilder: (c, s) =>
                  _fadePage(c, s, const CategoriesPage())),
          GoRoute(
              path: '/budgets',
              pageBuilder: (c, s) => _fadePage(c, s, const BudgetsPage())),
          GoRoute(
              path: '/savings-goals',
              pageBuilder: (c, s) =>
                  _fadePage(c, s, const SavingsGoalsPage())),
          GoRoute(
              path: '/reports',
              pageBuilder: (c, s) => _fadePage(c, s, const ReportsPage())),
          GoRoute(
              path: '/settings',
              pageBuilder: (c, s) => _fadePage(c, s, const SettingsPage())),
        ],
      ),
    ],
  );
}
