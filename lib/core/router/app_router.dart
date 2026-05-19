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
      GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
      GoRoute(path: '/signup', builder: (_, __) => const SignupPage()),
      ShellRoute(
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
              path: '/dashboard',
              builder: (_, __) => const DashboardPage()),
          GoRoute(
              path: '/accounts',
              builder: (_, __) => const AccountsPage()),
          GoRoute(
              path: '/credit-cards',
              builder: (_, __) => const CreditCardsPage()),
          GoRoute(
              path: '/credit-cards/:id',
              builder: (_, s) => CreditCardDetailPage(
                  id: s.pathParameters['id']!)),
          GoRoute(
              path: '/transactions',
              builder: (_, __) => const TransactionsPage()),
          GoRoute(
              path: '/categories',
              builder: (_, __) => const CategoriesPage()),
          GoRoute(
              path: '/budgets',
              builder: (_, __) => const BudgetsPage()),
          GoRoute(
              path: '/savings-goals',
              builder: (_, __) => const SavingsGoalsPage()),
          GoRoute(
              path: '/reports', builder: (_, __) => const ReportsPage()),
          GoRoute(
              path: '/settings',
              builder: (_, __) => const SettingsPage()),
        ],
      ),
    ],
  );
}
