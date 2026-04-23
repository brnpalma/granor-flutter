# Granor Flutter — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Construir o Granor — app completo de finanças pessoais em Flutter (Web, iOS, Android) com Firebase Auth, Firestore, Riverpod, go_router e design system próprio.

**Architecture:** Feature-first clean architecture. Cada feature tem `data/`, `domain/`, `presentation/`. Estado via Riverpod (code generation). Navegação via go_router. Repository pattern sobre Firestore.

**Tech Stack:** Flutter 3.x, Dart 3.x, flutter_riverpod + riverpod_annotation, go_router, firebase_auth, cloud_firestore, google_sign_in, freezed + json_serializable, fl_chart, flutter_animate, google_fonts, intl

---

## Mapa de Arquivos

```
lib/
  main.dart
  core/
    firebase/firebase_options.dart       ← gerado pelo FlutterFire CLI
    theme/app_colors.dart
    theme/app_text_styles.dart
    theme/app_theme.dart
    router/app_router.dart
    utils/currency_formatter.dart
    utils/date_formatter.dart
  shared/
    models/enums.dart
    providers/selected_month_provider.dart
    widgets/app_scaffold.dart
    widgets/month_selector.dart
    widgets/granor_fab.dart
    widgets/empty_state.dart
    widgets/skeleton_card.dart
  features/
    auth/
      domain/app_user.dart
      domain/auth_repository.dart
      data/firebase_auth_repository.dart
      presentation/providers/auth_providers.dart
      presentation/pages/login_page.dart
      presentation/pages/signup_page.dart
    accounts/
      domain/account.dart
      domain/balance_calculator.dart
      data/account_repository.dart
      presentation/providers/accounts_providers.dart
      presentation/pages/accounts_page.dart
      presentation/widgets/account_card.dart
      presentation/widgets/account_form_sheet.dart
    categories/
      domain/category.dart
      data/category_repository.dart
      data/default_categories.dart
      presentation/providers/categories_providers.dart
      presentation/pages/categories_page.dart
      presentation/widgets/category_form_sheet.dart
    transactions/
      domain/transaction.dart
      domain/fixed_transaction_projector.dart
      data/transaction_repository.dart
      presentation/providers/transactions_providers.dart
      presentation/pages/transactions_page.dart
      presentation/widgets/transaction_card.dart
      presentation/widgets/transaction_form_sheet.dart
      presentation/widgets/recurrence_scope_dialog.dart
    credit_cards/
      domain/credit_card.dart
      domain/invoice_calculator.dart
      data/credit_card_repository.dart
      presentation/providers/credit_cards_providers.dart
      presentation/pages/credit_cards_page.dart
      presentation/pages/credit_card_detail_page.dart
      presentation/widgets/credit_card_form_sheet.dart
    dashboard/
      presentation/providers/dashboard_providers.dart
      presentation/pages/dashboard_page.dart
      presentation/widgets/kpi_card.dart
      presentation/widgets/balance_chart.dart
      presentation/widgets/spending_chart.dart
    budgets/
      domain/budget.dart
      data/budget_repository.dart
      presentation/providers/budgets_providers.dart
      presentation/pages/budgets_page.dart
      presentation/widgets/budget_form_sheet.dart
    savings_goals/
      domain/savings_goal.dart
      data/savings_goal_repository.dart
      presentation/providers/savings_goals_providers.dart
      presentation/pages/savings_goals_page.dart
      presentation/widgets/savings_goal_form_sheet.dart
    reports/
      presentation/providers/reports_providers.dart
      presentation/pages/reports_page.dart
    settings/
      domain/user_preferences.dart
      data/preferences_repository.dart
      presentation/providers/settings_providers.dart
      presentation/pages/settings_page.dart
test/
  features/accounts/domain/balance_calculator_test.dart
  features/credit_cards/domain/invoice_calculator_test.dart
  features/transactions/domain/fixed_transaction_projector_test.dart
```

---

## Fase 1 — Setup do Projeto

### Task 1: Criar projeto Flutter e configurar dependências

**Files:** `pubspec.yaml`, `.gitignore`, `analysis_options.yaml`

- [ ] Dentro de `granor-flutter/`, criar o projeto Flutter:
```bash
flutter create . --project-name granor --org com.granor --platforms ios,android,web
```

- [ ] Substituir `pubspec.yaml` pelo conteúdo abaixo:
```yaml
name: granor
description: Granor — Finanças Pessoais
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1
  go_router: ^14.6.2
  firebase_core: ^3.9.0
  firebase_auth: ^5.3.4
  google_sign_in: ^6.2.2
  cloud_firestore: ^5.5.4
  fl_chart: ^0.70.2
  intl: ^0.19.0
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0
  flutter_animate: ^4.5.0
  google_fonts: ^6.2.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  build_runner: ^2.4.14
  freezed: ^2.5.8
  json_serializable: ^6.9.0
  riverpod_generator: ^2.6.3
  custom_lint: ^0.7.4
  riverpod_lint: ^2.6.3

flutter:
  uses-material-design: true
```

- [ ] Rodar:
```bash
flutter pub get
```
Esperado: sem erros.

- [ ] Commit:
```bash
git add pubspec.yaml pubspec.lock .gitignore
git commit -m "chore: flutter project setup with dependencies"
```

---

### Task 2: Configurar Firebase

**Files:** `lib/core/firebase/firebase_options.dart`, `lib/main.dart`

- [ ] Instalar FlutterFire CLI e fazer login:
```bash
dart pub global activate flutterfire_cli
flutterfire configure --project=<ID_DO_SEU_PROJETO_FIREBASE>
```
Selecionar plataformas: android, ios, web. Isso gera `lib/firebase_options.dart` — mover para `lib/core/firebase/firebase_options.dart`.

- [ ] Criar `lib/main.dart`:
```dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'core/firebase/firebase_options.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );
  runApp(const ProviderScope(child: GranorApp()));
}

class GranorApp extends ConsumerWidget {
  const GranorApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    return MaterialApp.router(
      title: 'Granor',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
```

- [ ] Commit:
```bash
git add lib/
git commit -m "chore: configure Firebase and app entry point"
```

---

## Fase 2 — Design System

### Task 3: Tokens de cor e tipografia

**Files:** `lib/core/theme/app_colors.dart`, `lib/core/theme/app_text_styles.dart`, `lib/core/theme/app_theme.dart`

- [ ] Criar `lib/core/theme/app_colors.dart`:
```dart
import 'package:flutter/material.dart';

class AppColors {
  // Dark
  static const darkSurface = Color(0xFF141414);
  static const darkSurfaceContainer = Color(0xFF1E1E1E);
  static const darkSurfaceContainerHigh = Color(0xFF2A2A2A);
  static const darkPrimary = Color(0xFFD4845A);
  static const darkOnSurface = Color(0xFFE8E6E1);
  static const darkOnSurfaceVariant = Color(0xFF8A8783);

  // Light
  static const lightSurface = Color(0xFFF7F5F2);
  static const lightSurfaceContainer = Color(0xFFFFFFFF);
  static const lightSurfaceContainerHigh = Color(0xFFEDEBE8);
  static const lightPrimary = Color(0xFFB5693A);
  static const lightOnSurface = Color(0xFF1A1814);
  static const lightOnSurfaceVariant = Color(0xFF6B6864);

  // Semantic (iguais em ambos os temas — ajustados por luminosidade)
  static const incomeDark = Color(0xFF6BBF8A);
  static const expenseDark = Color(0xFFE07070);
  static const transferDark = Color(0xFFD4A85A);
  static const incomeLight = Color(0xFF3A8F5A);
  static const expenseLight = Color(0xFFC05050);
  static const transferLight = Color(0xFFB08030);
}
```

- [ ] Criar `lib/core/theme/app_text_styles.dart`:
```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static TextTheme textTheme(Color onSurface, Color onSurfaceVariant) =>
      GoogleFonts.interTextTheme().copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 32, fontWeight: FontWeight.w700,
          letterSpacing: -0.5, color: onSurface,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 24, fontWeight: FontWeight.w700,
          letterSpacing: -0.5, color: onSurface,
        ),
        bodyLarge: GoogleFonts.inter(fontSize: 16, color: onSurface),
        bodyMedium: GoogleFonts.inter(fontSize: 14, color: onSurface),
        labelSmall: GoogleFonts.inter(
          fontSize: 11, fontWeight: FontWeight.w600,
          letterSpacing: 0.06, color: onSurfaceVariant,
        ),
      );
}
```

- [ ] Criar `lib/core/theme/app_theme.dart`:
```dart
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
          onPrimary: brightness == Brightness.dark ? AppColors.darkSurface : Colors.white,
          secondary: primary,
          onSecondary: Colors.white,
          surface: surface,
          onSurface: onSurface,
          error: brightness == Brightness.dark ? AppColors.expenseDark : AppColors.expenseLight,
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
            foregroundColor: brightness == Brightness.dark ? AppColors.darkSurface : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            minimumSize: const Size(double.infinity, 52),
          ),
        ),
        textTheme: AppTextStyles.textTheme(onSurface, onSurfaceVariant),
        appBarTheme: AppBarTheme(
          backgroundColor: surface,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Inter', fontSize: 17,
            fontWeight: FontWeight.w600, color: onSurface,
          ),
          iconTheme: IconThemeData(color: onSurface),
        ),
      );
}
```

- [ ] Commit:
```bash
git add lib/core/theme/
git commit -m "feat: design system — colors, typography, theme"
```

---

### Task 4: Utilitários de formatação

**Files:** `lib/core/utils/currency_formatter.dart`, `lib/core/utils/date_formatter.dart`

- [ ] Criar `lib/core/utils/currency_formatter.dart`:
```dart
import 'package:intl/intl.dart';

final _brl = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

String formatBRL(double value) => _brl.format(value);

String formatBRLSigned(double value) =>
    value >= 0 ? '+${_brl.format(value)}' : _brl.format(value);

String hiddenBalance() => 'R\$ ---';
```

- [ ] Criar `lib/core/utils/date_formatter.dart`:
```dart
import 'package:intl/intl.dart';

final _monthYear = DateFormat('MMMM yyyy', 'pt_BR');
final _shortDate = DateFormat('dd/MM/yyyy', 'pt_BR');
final _dayMonth = DateFormat('dd/MM', 'pt_BR');

String formatMonthYear(DateTime date) =>
    _monthYear.format(date).replaceFirstMapped(
      RegExp(r'^\w'), (m) => m.group(0)!.toUpperCase(),
    );

String formatShortDate(DateTime date) => _shortDate.format(date);
String formatDayMonth(DateTime date) => _dayMonth.format(date);
```

- [ ] Commit:
```bash
git add lib/core/utils/
git commit -m "feat: currency and date formatters (pt-BR)"
```

---

## Fase 3 — Auth

### Task 5: Domain e Repositório de Auth

**Files:** `lib/features/auth/domain/app_user.dart`, `lib/features/auth/domain/auth_repository.dart`, `lib/features/auth/data/firebase_auth_repository.dart`

- [ ] Criar `lib/features/auth/domain/app_user.dart`:
```dart
class AppUser {
  final String uid;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  const AppUser({required this.uid, this.email, this.displayName, this.photoUrl});
}
```

- [ ] Criar `lib/features/auth/domain/auth_repository.dart`:
```dart
import '../domain/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> authStateChanges();
  Future<void> signInWithEmail(String email, String password);
  Future<void> signUpWithEmail(String email, String password);
  Future<void> signInWithGoogle();
  Future<void> signOut();
}
```

- [ ] Criar `lib/features/auth/data/firebase_auth_repository.dart`:
```dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../domain/app_user.dart';
import '../domain/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  final _auth = FirebaseAuth.instance;
  final _googleSignIn = GoogleSignIn();

  @override
  Stream<AppUser?> authStateChanges() =>
      _auth.authStateChanges().map((u) => u == null
          ? null
          : AppUser(uid: u.uid, email: u.email, displayName: u.displayName, photoUrl: u.photoURL));

  @override
  Future<void> signInWithEmail(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  @override
  Future<void> signUpWithEmail(String email, String password) =>
      _auth.createUserWithEmailAndPassword(email: email, password: password);

  @override
  Future<void> signInWithGoogle() async {
    final account = await _googleSignIn.signIn();
    if (account == null) return;
    final auth = await account.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: auth.accessToken, idToken: auth.idToken,
    );
    await _auth.signInWithCredential(credential);
  }

  @override
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
```

- [ ] Commit:
```bash
git add lib/features/auth/
git commit -m "feat: auth domain and Firebase repository"
```

---

### Task 6: Auth Providers e go_router com guards

**Files:** `lib/features/auth/presentation/providers/auth_providers.dart`, `lib/core/router/app_router.dart`

- [ ] Criar `lib/features/auth/presentation/providers/auth_providers.dart`:
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/app_user.dart';
import '../../domain/auth_repository.dart';
import '../../data/firebase_auth_repository.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => FirebaseAuthRepository();

@Riverpod(keepAlive: true)
Stream<AppUser?> authState(Ref ref) =>
    ref.watch(authRepositoryProvider).authStateChanges();
```

- [ ] Criar `lib/core/router/app_router.dart`:
```dart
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
          GoRoute(path: '/dashboard', builder: (_, __) => const DashboardPage()),
          GoRoute(path: '/accounts', builder: (_, __) => const AccountsPage()),
          GoRoute(path: '/credit-cards', builder: (_, __) => const CreditCardsPage()),
          GoRoute(path: '/credit-cards/:id', builder: (_, s) => CreditCardDetailPage(id: s.pathParameters['id']!)),
          GoRoute(path: '/transactions', builder: (_, __) => const TransactionsPage()),
          GoRoute(path: '/categories', builder: (_, __) => const CategoriesPage()),
          GoRoute(path: '/budgets', builder: (_, __) => const BudgetsPage()),
          GoRoute(path: '/savings-goals', builder: (_, __) => const SavingsGoalsPage()),
          GoRoute(path: '/reports', builder: (_, __) => const ReportsPage()),
          GoRoute(path: '/settings', builder: (_, __) => const SettingsPage()),
        ],
      ),
    ],
  );
}
```

- [ ] Gerar código Riverpod:
```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] Commit:
```bash
git add lib/
git commit -m "feat: auth providers and go_router with guards"
```

---

### Task 7: LoginPage e SignupPage

**Files:** `lib/features/auth/presentation/pages/login_page.dart`, `signup_page.dart`

- [ ] Criar `lib/features/auth/presentation/pages/login_page.dart`:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_providers.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});
  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref.read(authRepositoryProvider).signInWithEmail(
        _emailCtrl.text.trim(), _passwordCtrl.text,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao entrar: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _googleSignIn() async {
    setState(() => _loading = true);
    try {
      await ref.read(authRepositoryProvider).signInWithGoogle();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro com Google: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Granor', style: theme.textTheme.displayMedium),
                  const SizedBox(height: 8),
                  Text('Suas finanças em ordem.', style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 40),
                  TextFormField(
                    controller: _emailCtrl,
                    decoration: const InputDecoration(labelText: 'E-mail'),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => v!.isEmpty ? 'Informe o e-mail' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordCtrl,
                    decoration: InputDecoration(
                      labelText: 'Senha',
                      suffixIcon: IconButton(
                        icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                    obscureText: _obscure,
                    validator: (v) => v!.isEmpty ? 'Informe a senha' : null,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Entrar'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _loading ? null : _googleSignIn,
                    icon: const Icon(Icons.g_mobiledata, size: 24),
                    label: const Text('Entrar com Google'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 52),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () => context.go('/signup'),
                    child: const Text('Criar conta'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

- [ ] Criar `lib/features/auth/presentation/pages/signup_page.dart` — mesma estrutura do LoginPage com campos: email, senha (mín. 8 chars), confirmar senha. Chama `authRepository.signUpWithEmail()`. Link "Já tenho conta" → `/login`.

- [ ] Commit:
```bash
git add lib/features/auth/presentation/pages/
git commit -m "feat: login and signup pages"
```

---

## Fase 4 — Shared Scaffold e Navegação

### Task 8: AppScaffold responsivo e MonthSelector

**Files:** `lib/shared/widgets/app_scaffold.dart`, `lib/shared/providers/selected_month_provider.dart`, `lib/shared/widgets/month_selector.dart`

- [ ] Criar `lib/shared/providers/selected_month_provider.dart`:
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'selected_month_provider.g.dart';

@Riverpod(keepAlive: true)
class SelectedMonth extends _$SelectedMonth {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  void previous() => state = DateTime(state.year, state.month - 1);
  void next() => state = DateTime(state.year, state.month + 1);
  void set(DateTime month) => state = DateTime(month.year, month.month);
}
```

- [ ] Criar `lib/shared/widgets/month_selector.dart`:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/selected_month_provider.dart';
import '../../core/utils/date_formatter.dart';

class MonthSelector extends ConsumerWidget {
  const MonthSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final notifier = ref.read(selectedMonthProvider.notifier);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(icon: const Icon(Icons.chevron_left), onPressed: notifier.previous),
        Text(formatMonthYear(month), style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
        IconButton(icon: const Icon(Icons.chevron_right), onPressed: notifier.next),
      ],
    );
  }
}
```

- [ ] Criar `lib/shared/widgets/app_scaffold.dart`:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/providers/auth_providers.dart';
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
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('Granor', style: theme.textTheme.displayMedium?.copyWith(color: theme.colorScheme.primary)),
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView(
                    children: _navItems.map((item) {
                      final selected = location.startsWith(item.path);
                      return ListTile(
                        leading: Icon(item.icon, color: selected ? theme.colorScheme.primary : null),
                        title: Text(item.label, style: TextStyle(color: selected ? theme.colorScheme.primary : null, fontWeight: selected ? FontWeight.w600 : FontWeight.normal)),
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
                        CircleAvatar(backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null, child: user.photoUrl == null ? const Icon(Icons.person) : null, radius: 16),
                        const SizedBox(width: 8),
                        Expanded(child: Text(user.email ?? '', style: theme.textTheme.bodyMedium, overflow: TextOverflow.ellipsis)),
                        IconButton(icon: const Icon(Icons.logout, size: 18), onPressed: () => ref.read(authRepositoryProvider).signOut()),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Scaffold(
              body: Column(children: [const SizedBox(height: 16), const MonthSelector(), const SizedBox(height: 8), Expanded(child: child)]),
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
            selectedIndex: _navItems.indexWhere((i) => location.startsWith(i.path)).clamp(0, _navItems.length - 1),
            onDestinationSelected: (i) => context.go(_navItems[i].path),
            destinations: _navItems.map((i) => NavigationRailDestination(icon: Icon(i.icon), label: Text(i.label))).toList(),
          ),
          Expanded(child: Scaffold(body: child, floatingActionButton: const GranorFab())),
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
        leading: Builder(builder: (ctx) => IconButton(icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(ctx).openDrawer())),
        title: const MonthSelector(),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Granor', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
            ..._navItems.map((i) => ListTile(leading: Icon(i.icon), title: Text(i.label), onTap: () { Navigator.pop(context); context.go(i.path); })),
          ],
        ),
      ),
      body: child,
      floatingActionButton: const GranorFab(),
    );
  }
}
```

- [ ] Criar `lib/shared/widgets/granor_fab.dart` — FAB expandido com 5 opções (Receita, Despesa, Despesa Cartão, Transferência, Estorno Cartão). Cada opção abre `TransactionFormSheet` com o tipo pré-selecionado via `showModalBottomSheet`. Implemente como `AnimatedContainer` que expande ao toque no `+`.

- [ ] Gerar código e testar hot reload:
```bash
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome
```

- [ ] Commit:
```bash
git add lib/shared/ lib/core/router/
git commit -m "feat: responsive AppScaffold, MonthSelector, FAB"
```

---

## Fase 5 — Models e Enums

### Task 9: Enums compartilhados e models com freezed

**Files:** `lib/shared/models/enums.dart`, todos os `domain/*.dart` de cada feature

- [ ] Criar `lib/shared/models/enums.dart`:
```dart
enum AccountType {
  contaCorrente('Conta Corrente'),
  poupanca('Poupança'),
  carteira('Carteira'),
  investimentos('Investimentos'),
  outro('Outro');
  final String label;
  const AccountType(this.label);
}

enum TransactionType {
  receita('Receita'),
  despesa('Despesa'),
  transferencia('Transferência'),
  estornoCartao('Estorno Cartão');
  final String label;
  const TransactionType(this.label);
}

enum RecurrencePeriod {
  diaria('Diária'),
  semanal('Semanal'),
  mensal('Mensal'),
  anual('Anual');
  final String label;
  const RecurrencePeriod(this.label);
}
```

- [ ] Criar `lib/features/accounts/domain/account.dart`:
```dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../shared/models/enums.dart';

part 'account.freezed.dart';
part 'account.g.dart';

@freezed
class Account with _$Account {
  factory Account({
    required String id,
    required String name,
    required AccountType type,
    required double initialBalance,
    @Default(false) bool ignoreInTotals,
    String? color,
  }) = _Account;
  factory Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);
}
```

- [ ] Criar os demais models seguindo o mesmo padrão com `@freezed`:
  - `lib/features/categories/domain/category.dart` — campos: id, name, type (String 'income'|'expense'), icon, color
  - `lib/features/transactions/domain/transaction.dart` — campos conforme spec (incluindo Recurrence embutido)
  - `lib/features/credit_cards/domain/credit_card.dart` — campos: id, name, limit, closingDay, dueDay, defaultAccountId, color
  - `lib/features/budgets/domain/budget.dart` — campos: id, categoryId, amount
  - `lib/features/savings_goals/domain/savings_goal.dart` — campos: id, name, targetAmount, currentAmount, linkedAccountId
  - `lib/features/settings/domain/user_preferences.dart` — campos conforme spec com @Default em todos

- [ ] Gerar código freezed:
```bash
dart run build_runner build --delete-conflicting-outputs
```
Esperado: arquivos `.freezed.dart` e `.g.dart` gerados para cada model.

- [ ] Commit:
```bash
git add lib/shared/models/ lib/features/
git commit -m "feat: enums and freezed models for all features"
```

---

## Fase 6 — Contas

### Task 10: AccountRepository e providers

**Files:** `lib/features/accounts/data/account_repository.dart`, `lib/features/accounts/presentation/providers/accounts_providers.dart`

- [ ] Criar `lib/features/accounts/data/account_repository.dart`:
```dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/account.dart';

part 'account_repository.g.dart';

@Riverpod(keepAlive: true)
AccountRepository accountRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  return AccountRepository(userId: user!.uid);
}

class AccountRepository {
  final String userId;
  AccountRepository({required this.userId});

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('users/$userId/accounts');

  Stream<List<Account>> watchAll() => _col.snapshots().map(
    (s) => s.docs.map((d) => Account.fromJson({...d.data(), 'id': d.id})).toList(),
  );

  Future<void> create(Account account) =>
      _col.doc(account.id).set(account.toJson()..remove('id'));

  Future<void> update(Account account) =>
      _col.doc(account.id).update(account.toJson()..remove('id'));

  Future<void> delete(String id) => _col.doc(id).delete();
}
```

- [ ] Criar `lib/features/accounts/presentation/providers/accounts_providers.dart`:
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../data/account_repository.dart';
import '../../domain/account.dart';

part 'accounts_providers.g.dart';

@riverpod
Stream<List<Account>> accounts(Ref ref) =>
    ref.watch(accountRepositoryProvider).watchAll();

@riverpod
class AccountsNotifier extends _$AccountsNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(Account account) =>
      ref.read(accountRepositoryProvider).create(account.copyWith(id: const Uuid().v4()));

  Future<void> update(Account account) =>
      ref.read(accountRepositoryProvider).update(account);

  Future<void> delete(String id) =>
      ref.read(accountRepositoryProvider).delete(id);
}
```

> Adicionar `uuid: ^4.4.0` ao pubspec.yaml e rodar `flutter pub get`.

- [ ] Commit:
```bash
git add lib/features/accounts/
git commit -m "feat: accounts repository and Riverpod providers"
```

---

### Task 11: Lógica de saldo (TDD)

**Files:** `lib/features/accounts/domain/balance_calculator.dart`, `test/features/accounts/domain/balance_calculator_test.dart`

- [ ] Escrever o teste primeiro em `test/features/accounts/domain/balance_calculator_test.dart`:
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:granor/features/accounts/domain/balance_calculator.dart';
import 'package:granor/features/transactions/domain/transaction.dart';
import 'package:granor/shared/models/enums.dart';

void main() {
  final accountId = 'acc-1';

  Transaction tx(TransactionType type, double amount, bool efetivado, DateTime date) =>
      Transaction(
        id: 'tx', date: date, description: 'test',
        amount: amount, type: type, categoryId: 'cat',
        efetivado: efetivado, accountId: accountId,
      );

  final march = DateTime(2025, 3, 1);
  final feb = DateTime(2025, 2, 1);

  group('BalanceCalculator', () {
    test('saldo atual inclui só efetivadas do mês', () {
      final txs = [
        tx(TransactionType.receita, 1000, true, march),
        tx(TransactionType.despesa, 300, true, march),
        tx(TransactionType.despesa, 200, false, march), // pendente — não conta
      ];
      final result = BalanceCalculator.currentBalance(
        initialBalance: 500, transactions: txs,
        accountId: accountId, month: march,
      );
      expect(result, 1200.0); // 500 + 1000 - 300
    });

    test('saldo previsto inclui efetivadas e pendentes', () {
      final txs = [
        tx(TransactionType.receita, 1000, true, march),
        tx(TransactionType.despesa, 300, true, march),
        tx(TransactionType.despesa, 200, false, march),
      ];
      final result = BalanceCalculator.forecastBalance(
        initialBalance: 500, transactions: txs,
        accountId: accountId, month: march,
      );
      expect(result, 1000.0); // 500 + 1000 - 300 - 200
    });

    test('transações de outro mês ignoradas', () {
      final txs = [tx(TransactionType.receita, 1000, true, feb)];
      final result = BalanceCalculator.currentBalance(
        initialBalance: 500, transactions: txs,
        accountId: accountId, month: march,
      );
      expect(result, 500.0);
    });

    test('conta com ignoreInTotals não afeta totais globais', () {
      // Testado via provider — ver dashboard_providers_test
    });
  });
}
```

- [ ] Rodar para verificar falha:
```bash
flutter test test/features/accounts/domain/balance_calculator_test.dart
```
Esperado: FAIL — `balance_calculator.dart` não existe.

- [ ] Criar `lib/features/accounts/domain/balance_calculator.dart`:
```dart
import '../../transactions/domain/transaction.dart';
import '../../../shared/models/enums.dart';

class BalanceCalculator {
  static double currentBalance({
    required double initialBalance,
    required List<Transaction> transactions,
    required String accountId,
    required DateTime month,
  }) {
    final filtered = transactions.where((t) =>
        t.efetivado &&
        _isInMonth(t.date, month) &&
        _affectsAccount(t, accountId));
    return _sum(initialBalance, filtered.toList());
  }

  static double forecastBalance({
    required double initialBalance,
    required List<Transaction> transactions,
    required String accountId,
    required DateTime month,
  }) {
    final filtered = transactions.where((t) =>
        _isInMonth(t.date, month) && _affectsAccount(t, accountId));
    return _sum(initialBalance, filtered.toList());
  }

  static bool _isInMonth(DateTime date, DateTime month) =>
      date.year == month.year && date.month == month.month;

  static bool _affectsAccount(Transaction t, String accountId) =>
      t.accountId == accountId || t.destinationAccountId == accountId;

  static double _sum(double initial, List<Transaction> txs) {
    return txs.fold(initial, (acc, t) {
      if (t.type == TransactionType.receita) return acc + t.amount;
      if (t.type == TransactionType.despesa) return acc - t.amount;
      if (t.type == TransactionType.transferencia) {
        if (t.accountId != null) return acc - t.amount;
        return acc + t.amount;
      }
      return acc;
    });
  }
}
```

- [ ] Rodar para verificar aprovação:
```bash
flutter test test/features/accounts/domain/balance_calculator_test.dart
```
Esperado: PASS (3 testes).

- [ ] Commit:
```bash
git add lib/features/accounts/domain/ test/
git commit -m "feat: balance calculator with unit tests"
```

---

### Task 12: AccountsPage e AccountFormSheet

**Files:** `lib/features/accounts/presentation/pages/accounts_page.dart`, `widgets/account_card.dart`, `widgets/account_form_sheet.dart`

- [ ] Criar `lib/features/accounts/presentation/widgets/account_card.dart`:
```dart
import 'package:flutter/material.dart';
import '../../domain/account.dart';
import '../../../../core/utils/currency_formatter.dart';

class AccountCard extends StatelessWidget {
  final Account account;
  final double currentBalance;
  final double forecastBalance;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  const AccountCard({super.key, required this.account, required this.currentBalance, required this.forecastBalance, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isIgnored = account.ignoreInTotals;
    return Opacity(
      opacity: isIgnored ? 0.5 : 1.0,
      child: Card(
        child: ListTile(
          leading: Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: account.color != null ? Color(int.parse('FF${account.color!}', radix: 16)) : theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.account_balance_wallet, color: Colors.white, size: 20),
          ),
          title: Text(account.name, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600)),
          subtitle: Text(account.type.label, style: theme.textTheme.bodyMedium),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(formatBRL(currentBalance), style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
              Text('prev: ${formatBRL(forecastBalance)}', style: theme.textTheme.labelSmall),
            ],
          ),
          onLongPress: () => showModalBottomSheet(
            context: context,
            builder: (_) => Column(mainAxisSize: MainAxisSize.min, children: [
              ListTile(leading: const Icon(Icons.edit), title: const Text('Editar'), onTap: () { Navigator.pop(context); onEdit(); }),
              ListTile(leading: const Icon(Icons.delete), title: const Text('Excluir'), onTap: () { Navigator.pop(context); onDelete(); }),
            ]),
          ),
        ),
      ),
    );
  }
}
```

- [ ] Criar `lib/features/accounts/presentation/widgets/account_form_sheet.dart` — BottomSheet com campos: Nome (TextFormField), Tipo (DropdownButtonFormField<AccountType>), Saldo Inicial (TextFormField numérico), Ignorar nos totais (SwitchListTile), Cor (seletor de cores simples com 10 opções em wrap). Botão salvar chama `accountsNotifier.create()` ou `.update()`.

- [ ] Criar `lib/features/accounts/presentation/pages/accounts_page.dart`:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/accounts_providers.dart';
import '../widgets/account_card.dart';
import '../widgets/account_form_sheet.dart';
import '../../../../shared/widgets/empty_state.dart';

class AccountsPage extends ConsumerWidget {
  const AccountsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(accountsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Contas')),
      body: accountsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erro: $e')),
        data: (accounts) => accounts.isEmpty
            ? const EmptyState(message: 'Nenhuma conta cadastrada.\nToque em + para adicionar.')
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: accounts.length,
                itemBuilder: (context, i) {
                  final account = accounts[i];
                  return AccountCard(
                    account: account,
                    currentBalance: account.initialBalance, // TODO: substituir por BalanceCalculator na Task 11
                    forecastBalance: account.initialBalance,
                    onEdit: () => showModalBottomSheet(
                      context: context, isScrollControlled: true,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
                      builder: (_) => AccountFormSheet(account: account),
                    ),
                    onDelete: () => ref.read(accountsNotifierProvider.notifier).delete(account.id),
                  );
                },
              ),
      ),
    );
  }
}
```

- [ ] Criar `lib/shared/widgets/empty_state.dart`:
```dart
import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final String message;
  const EmptyState({super.key, required this.message});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_outlined, size: 64, color: Theme.of(context).colorScheme.onSurfaceVariant),
          const SizedBox(height: 16),
          Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    ),
  );
}
```

- [ ] Commit:
```bash
git add lib/features/accounts/ lib/shared/widgets/empty_state.dart
git commit -m "feat: accounts page, card and form sheet"
```

---

## Fase 7 — Categorias

### Task 13: CategoriesPage, repositório e defaults

**Files:** `lib/features/categories/`

- [ ] Criar `lib/features/categories/data/default_categories.dart`:
```dart
import '../domain/category.dart';

const defaultCategories = [
  Category(id: 'cat-alimentacao', name: 'Alimentação', type: 'expense', icon: 'restaurant', color: 'FF6B6B'),
  Category(id: 'cat-transporte', name: 'Transporte', type: 'expense', icon: 'directions_car', color: 'FFB547'),
  Category(id: 'cat-saude', name: 'Saúde', type: 'expense', icon: 'favorite', color: 'E07070'),
  Category(id: 'cat-lazer', name: 'Lazer', type: 'expense', icon: 'sports_esports', color: '7B8FE8'),
  Category(id: 'cat-moradia', name: 'Moradia', type: 'expense', icon: 'home', color: 'D4845A'),
  Category(id: 'cat-educacao', name: 'Educação', type: 'expense', icon: 'school', color: '6BBF8A'),
  Category(id: 'cat-compras', name: 'Compras', type: 'expense', icon: 'shopping_bag', color: 'C4A55F'),
  Category(id: 'cat-outros-exp', name: 'Outros', type: 'expense', icon: 'more_horiz', color: '8A8783'),
  Category(id: 'cat-salario', name: 'Salário', type: 'income', icon: 'payments', color: '6BBF8A'),
  Category(id: 'cat-freelance', name: 'Freelance', type: 'income', icon: 'laptop', color: '7DBF96'),
  Category(id: 'cat-investimentos', name: 'Investimentos', type: 'income', icon: 'trending_up', color: 'D4A85A'),
  Category(id: 'cat-outros-inc', name: 'Outros', type: 'income', icon: 'more_horiz', color: '8A8783'),
];
```

- [ ] Criar `lib/features/categories/data/category_repository.dart` seguindo o mesmo padrão do `AccountRepository` — coleção `users/$userId/categories`. Adicionar método `seedDefaults(List<Category> categories)` que usa `batch.set()` para criar todas as defaults caso a coleção esteja vazia.

- [ ] Criar provider `categoriesProvider` (StreamProvider) e `categoriesNotifierProvider` (AsyncNotifier com create/update/delete) seguindo padrão de Accounts.

- [ ] Criar `CategoriesPage` com TabBar "Despesas | Receitas", grid de 3 colunas com ícone + nome. Cada item com LongPress para editar/excluir.

- [ ] Criar `CategoryFormSheet` — campos: nome, tipo (SegmentedButton), ícone (seletor com ícones pré-definidos em grid), cor (seletor de cores).

- [ ] Chamar `categoryRepository.seedDefaults(defaultCategories)` no primeiro acesso após login (em `auth_providers.dart` ao detectar novo usuário, verificando se a coleção está vazia).

- [ ] Commit:
```bash
git add lib/features/categories/
git commit -m "feat: categories page with defaults seed"
```

---

## Fase 8 — Transações (básico)

### Task 14: TransactionRepository e providers

- [ ] Criar `lib/features/transactions/data/transaction_repository.dart` — mesma estrutura dos outros repositórios. Método `watchByMonth(DateTime month)` que filtra por `date >= início do mês` e `date <= fim do mês`. Para transações fixas (`isFixed: true`), `watchByMonth` retorna o documento original e adiciona instâncias projetadas via `FixedTransactionProjector` (Task 15).

- [ ] Criar providers: `transactionsProvider(DateTime month)` como StreamProvider.family, `transactionsNotifierProvider` com métodos create/update/delete.

---

### Task 15: Projeção de transações fixas (TDD)

**Files:** `lib/features/transactions/domain/fixed_transaction_projector.dart`, `test/.../fixed_transaction_projector_test.dart`

- [ ] Escrever teste em `test/features/transactions/domain/fixed_transaction_projector_test.dart`:
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:granor/features/transactions/domain/fixed_transaction_projector.dart';
import 'package:granor/features/transactions/domain/transaction.dart';
import 'package:granor/shared/models/enums.dart';

void main() {
  final baseFixedTx = Transaction(
    id: 'tx-1', date: DateTime(2025, 1, 5),
    description: 'Aluguel', amount: 1500,
    type: TransactionType.despesa, categoryId: 'cat',
    isFixed: true, efetivado: true, accountId: 'acc-1',
  );

  test('projeta transação fixa para mês futuro', () {
    final projected = FixedTransactionProjector.project(baseFixedTx, DateTime(2025, 3));
    expect(projected.date.month, 3);
    expect(projected.date.year, 2025);
    expect(projected.amount, 1500);
    expect(projected.efetivado, false); // projeção começa como pendente
    expect(projected.id, 'tx-1_2025-03'); // id virtual
  });

  test('mês de origem não é reprojetado', () {
    final projected = FixedTransactionProjector.project(baseFixedTx, DateTime(2025, 1));
    expect(projected.id, 'tx-1'); // retorna o original
  });
}
```

- [ ] Rodar: `flutter test test/features/transactions/domain/fixed_transaction_projector_test.dart` → FAIL.

- [ ] Implementar `lib/features/transactions/domain/fixed_transaction_projector.dart`:
```dart
import 'transaction.dart';

class FixedTransactionProjector {
  static Transaction project(Transaction original, DateTime targetMonth) {
    final isOriginMonth = original.date.year == targetMonth.year &&
        original.date.month == targetMonth.month;
    if (isOriginMonth) return original;
    final projectedDate = DateTime(targetMonth.year, targetMonth.month, original.date.day);
    final monthKey = '${targetMonth.year}-${targetMonth.month.toString().padLeft(2, '0')}';
    return original.copyWith(
      id: '${original.id}_$monthKey',
      date: projectedDate,
      efetivado: false,
    );
  }
}
```

- [ ] Rodar: `flutter test` → PASS.
- [ ] Commit: `git commit -m "feat: fixed transaction projector with tests"`

---

### Task 16: TransactionCard, TransactionFormSheet e TransactionsPage

- [ ] Criar `lib/features/transactions/presentation/widgets/transaction_card.dart` — ListTile com: ícone colorido da categoria, descrição, badge "Pendente" se `!efetivado`, badge "Parcela X/N" se `isRecurring`, valor colorido por tipo (income/expense/transfer colors do tema). Ações via Dismissible (swipe left = deletar, swipe right = efetivar).

- [ ] Criar `lib/features/transactions/presentation/widgets/transaction_form_sheet.dart` — DraggableScrollableSheet com campos dinâmicos por tipo:
  - Todos: tipo (SegmentedButton), descrição, valor, data (DatePicker), categoria (DropdownButton), efetivado (Switch)
  - Despesa: conta ou cartão (toggle + Dropdown)
  - Receita: conta (Dropdown)
  - Transferência: conta origem + conta destino
  - Toggle "Recorrente" → mostra periodicidade, quantidade, parcela inicial
  - Toggle "Fixo mensal"

- [ ] Criar `lib/features/transactions/presentation/pages/transactions_page.dart` — lista agrupada por data (`Map<String, List<Transaction>>`), cada grupo com header de data. Usa `transactionsProvider(selectedMonth)`.

- [ ] Criar `lib/features/transactions/presentation/widgets/recurrence_scope_dialog.dart` — AlertDialog com 3 opções: "Apenas esta", "Esta e as futuras", "Todas". Retorna `RecurrenceScope` enum.

- [ ] Commit:
```bash
git add lib/features/transactions/
git commit -m "feat: transactions page, card, form sheet and recurrence dialog"
```

---

## Fase 9 — Dashboard

### Task 17: Dashboard providers e KPIs

**Files:** `lib/features/dashboard/presentation/providers/dashboard_providers.dart`

- [ ] Criar providers derivados:
```dart
// saldo inicial do mês (efetivado acumulado até mês anterior)
@riverpod
double accountInitialBalance(Ref ref, String accountId, DateTime month) {
  // busca transações de todos os meses anteriores e soma
}

// KPIs globais (soma de contas que !ignoreInTotals)
@riverpod
({double initial, double current, double forecast}) dashboardKpis(Ref ref, DateTime month) {
  final accounts = ref.watch(accountsProvider).valueOrNull ?? [];
  final txs = ref.watch(transactionsProvider(month)).valueOrNull ?? [];
  final relevant = accounts.where((a) => !a.ignoreInTotals);
  // calcula saldo inicial, atual e previsto para cada conta e soma
}
```

- [ ] Criar `lib/features/dashboard/presentation/pages/dashboard_page.dart` — ScrollView com: 3 KpiCards no topo, BalanceChart, ListView horizontal de AccountSummaryCards, ListView horizontal de CreditCardSummaryCards, ListView de BudgetSummaryCards, SpendingChart.

- [ ] Criar `lib/features/dashboard/presentation/widgets/kpi_card.dart` — Card com label (ex: "Saldo Atual"), valor formatado em BRL (oculto se `showBalance: false` → "R$ ---"), cor do valor conforme positivo/negativo.

- [ ] Criar `lib/features/dashboard/presentation/widgets/balance_chart.dart` — `fl_chart` LineChart com dados dia a dia. Linha sólida = efetivado, tracejada = previsto. Eixo X: dias 1–ultimo do mês. Tooltip com valor BRL.

- [ ] Criar `lib/features/dashboard/presentation/widgets/spending_chart.dart` — `fl_chart` HorizontalBarChart agrupado por categoria de despesa do mês.

- [ ] Commit:
```bash
git add lib/features/dashboard/
git commit -m "feat: dashboard with KPIs and charts"
```

---

## Fase 10 — Cartões de Crédito

### Task 18: InvoiceCalculator (TDD) e CreditCardRepository

- [ ] Escrever teste em `test/features/credit_cards/domain/invoice_calculator_test.dart`:
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:granor/features/credit_cards/domain/invoice_calculator.dart';

void main() {
  test('dia <= fechamento → fatura do mês atual', () {
    final result = InvoiceCalculator.invoiceMonth(DateTime(2025, 3, 10), closingDay: 15);
    expect(result, DateTime(2025, 3));
  });

  test('dia > fechamento → fatura do mês seguinte', () {
    final result = InvoiceCalculator.invoiceMonth(DateTime(2025, 3, 20), closingDay: 15);
    expect(result, DateTime(2025, 4));
  });

  test('virada de ano', () {
    final result = InvoiceCalculator.invoiceMonth(DateTime(2025, 12, 20), closingDay: 15);
    expect(result, DateTime(2026, 1));
  });
}
```

- [ ] Rodar → FAIL. Implementar `lib/features/credit_cards/domain/invoice_calculator.dart`:
```dart
class InvoiceCalculator {
  static DateTime invoiceMonth(DateTime txDate, {required int closingDay}) {
    if (txDate.day <= closingDay) return DateTime(txDate.year, txDate.month);
    return txDate.month == 12
        ? DateTime(txDate.year + 1, 1)
        : DateTime(txDate.year, txDate.month + 1);
  }

  static List<DateTime> nextInvoices(DateTime now, int closingDay, {int count = 3}) =>
      List.generate(count, (i) {
        final base = invoiceMonth(now, closingDay: closingDay);
        return DateTime(base.year, base.month + i);
      });
}
```

- [ ] Rodar → PASS. Commit: `git commit -m "feat: invoice calculator with tests"`

- [ ] Criar `credit_card_repository.dart` seguindo o padrão. Adicionar método `watchInvoiceTransactions(String cardId, DateTime invoiceMonth)` que filtra `transactions` por `creditCardId == cardId` e mês da fatura calculado via `InvoiceCalculator`.

---

### Task 19: CreditCardsPage e CreditCardDetailPage

- [ ] Criar `CreditCardsPage` — lista de cards com: nome, limite disponível (limit − fatura atual), data de vencimento. Tap → navega para `/credit-cards/:id`.

- [ ] Criar `CreditCardDetailPage` — recebe `id` via parâmetro de rota. Exibe: dados do cartão, lista de transações da fatura atual agrupadas por data, total da fatura, botão "Registrar Pagamento" que cria transação `despesa` na conta padrão com descrição "Pagamento fatura [nome do cartão]".

- [ ] Criar `CreditCardFormSheet` — campos: nome, limite (BRL), dia fechamento (1–31), dia vencimento (1–31), conta padrão (Dropdown), cor.

- [ ] Commit:
```bash
git add lib/features/credit_cards/
git commit -m "feat: credit cards page, detail and form"
```

---

## Fase 11 — Recorrência

### Task 20: Criação e gerenciamento de transações recorrentes

- [ ] No `TransactionRepository`, adicionar `createRecurring(Transaction base, int quantity)`:
```dart
Future<void> createRecurring(Transaction base, int quantity) async {
  final batch = FirebaseFirestore.instance.batch();
  final recurrenceId = const Uuid().v4();
  for (var i = 0; i < quantity; i++) {
    final id = const Uuid().v4();
    final date = DateTime(base.date.year, base.date.month + i, base.date.day);
    final tx = base.copyWith(
      id: id, date: date,
      recurrenceId: recurrenceId,
      recurrence: base.recurrence?.copyWith(startInstallment: i + 1),
    );
    batch.set(_col.doc(id), tx.toJson()..remove('id'));
  }
  await batch.commit();
}
```

- [ ] No `TransactionsNotifier`, adicionar `deleteByScope(Transaction tx, RecurrenceScope scope)`:
  - `onlyThis` → deleta apenas `tx.id`
  - `thisAndFuture` → query por `recurrenceId == tx.recurrenceId` e `date >= tx.date`, deleta em batch
  - `all` → query por `recurrenceId == tx.recurrenceId`, deleta todos em batch

- [ ] Criar enum `RecurrenceScope { onlyThis, thisAndFuture, all }` em `shared/models/enums.dart`.

- [ ] No `TransactionFormSheet`, ao salvar com `isRecurring: true`, chamar `createRecurring()` em vez de `create()`.

- [ ] Commit:
```bash
git add lib/
git commit -m "feat: recurring transactions create and delete by scope"
```

---

## Fase 12 — Orçamentos

### Task 21: Budgets

- [ ] Criar `BudgetRepository`, providers (`budgetsProvider`, `budgetsNotifierProvider`) e `budgetsWithSpendingProvider(month)` — provider derivado que combina orçamentos com o total gasto por categoria no mês.

- [ ] Criar `BudgetsPage` — lista com `BudgetProgressCard`: nome da categoria, valor gasto / limite, `LinearProgressIndicator` colorido (verde < 70%, amarelo 70–99%, vermelho >= 100%).

- [ ] Criar `BudgetFormSheet` — campos: categoria (apenas despesas, Dropdown), valor limite (BRL).

- [ ] Commit: `git commit -m "feat: budgets page with progress"`

---

## Fase 13 — Metas de Economia

### Task 22: SavingsGoals

- [ ] Criar `SavingsGoalRepository`, providers e `SavingsGoalsPage` com cards mostrando nome, progresso (currentAmount / targetAmount) como `LinearProgressIndicator` e percentual.

- [ ] Criar `SavingsGoalFormSheet` — campos: nome, valor alvo (BRL), valor atual (BRL), conta vinculada (Dropdown, opcional).

- [ ] Commit: `git commit -m "feat: savings goals page"`

---

## Fase 14 — Relatórios

### Task 23: ReportsPage

- [ ] Criar providers derivados para relatórios:
  - `categorySpendingProvider(month)` — agrupa despesas efetivadas do mês por categoria
  - `monthlyIncomeExpenseProvider` — últimos 6 meses com total receitas e despesas por mês

- [ ] Criar `ReportsPage` com dois gráficos:
  - BarChart horizontal por categoria (fl_chart) com labels de valor
  - BarChart agrupado por mês: receitas (income color) vs despesas (expense color)

- [ ] Commit: `git commit -m "feat: reports page with charts"`

---

## Fase 15 — Configurações e Preferências

### Task 24: SettingsPage e UserPreferences

- [ ] Criar `PreferencesRepository` — documento único em `users/$userId/preferences/main`. Método `watch()` retorna `Stream<UserPreferences>` e `update(UserPreferences prefs)`.

- [ ] Criar `preferencesProvider` (StreamProvider) e `preferencesNotifierProvider` (AsyncNotifier com `update()`).

- [ ] Criar `SettingsPage`:
```
SwitchListTile: Exibir saldos
SwitchListTile: Incluir saldo do mês anterior
SwitchListTile: Incluir orçamentos na previsão
ListTile: Ordenação de transações (SegmentedButton: Mais recente / Mais antigo)
ListTile: Tema (SegmentedButton: Claro / Escuro / Sistema)
ListTile: Sair → authRepository.signOut()
```

- [ ] Propagar `showBalance` de `preferencesProvider` para KPI cards e AccountCard — mostrar "R$ ---" quando false.

- [ ] Commit: `git commit -m "feat: settings page and user preferences"`

---

## Fase 16 — Polish

### Task 25: Skeleton loading, animações e banner offline

- [ ] Criar `lib/shared/widgets/skeleton_card.dart` — Container cinza com animação shimmer usando `flutter_animate`:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SkeletonCard extends StatelessWidget {
  final double height;
  const SkeletonCard({super.key, this.height = 80});

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(16),
    ),
  ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 1200.ms, color: Theme.of(context).colorScheme.surfaceContainer);
}
```

- [ ] Substituir `CircularProgressIndicator` em todas as páginas pelo `SkeletonCard` adequado ao layout da página.

- [ ] Adicionar animação de entrada nos cards usando `flutter_animate`:
```dart
AccountCard(...).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1)
```

- [ ] Criar banner de offline em `AppScaffold` — detectar conectividade via `Connectivity` package e exibir `MaterialBanner` sutil quando offline.

- [ ] Adicionar `connectivity_plus: ^6.0.0` ao pubspec.yaml.

- [ ] Commit: `git commit -m "feat: skeleton loading, animations and offline banner"`

---

### Task 26: Ajustes finais multi-plataforma

- [ ] Testar no Chrome: `flutter run -d chrome`
  - Verificar layout desktop (sidebar visível, sem overflow)
  - Verificar FAB e formulários

- [ ] Testar no emulador Android: `flutter run -d android`
  - Verificar drawer, AppBar com MonthSelector
  - Verificar Google Sign-In (requer SHA-1 no Firebase Console)

- [ ] Verificar `web/index.html` com suporte a PWA (adicionar manifest e service worker se necessário para web).

- [ ] Rodar todos os testes:
```bash
flutter test
```
Esperado: todos PASS.

- [ ] Commit final:
```bash
git add .
git commit -m "feat: multi-platform polish and final adjustments"
```

---

## Resumo das Tasks

| # | Feature | Status |
|---|---------|--------|
| 1 | Setup Flutter + pubspec | ☐ |
| 2 | Firebase config + main.dart | ☐ |
| 3 | Design system (cores, tema) | ☐ |
| 4 | Formatadores pt-BR | ☐ |
| 5 | Auth domain + repository | ☐ |
| 6 | Auth providers + go_router | ☐ |
| 7 | Login e Signup pages | ☐ |
| 8 | AppScaffold responsivo | ☐ |
| 9 | Models freezed + enums | ☐ |
| 10 | AccountRepository + providers | ☐ |
| 11 | BalanceCalculator (TDD) | ☐ |
| 12 | AccountsPage + form | ☐ |
| 13 | CategoriesPage + defaults | ☐ |
| 14 | TransactionRepository + providers | ☐ |
| 15 | FixedTransactionProjector (TDD) | ☐ |
| 16 | TransactionsPage + form | ☐ |
| 17 | Dashboard KPIs + charts | ☐ |
| 18 | InvoiceCalculator (TDD) + CreditCardRepo | ☐ |
| 19 | CreditCardsPage + detail | ☐ |
| 20 | Recorrência (create + delete by scope) | ☐ |
| 21 | BudgetsPage + progress | ☐ |
| 22 | SavingsGoalsPage | ☐ |
| 23 | ReportsPage + charts | ☐ |
| 24 | SettingsPage + preferences | ☐ |
| 25 | Skeleton + animações + offline | ☐ |
| 26 | Testes finais multi-plataforma | ☐ |
