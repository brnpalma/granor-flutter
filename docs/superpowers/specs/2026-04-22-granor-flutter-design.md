# Granor Flutter — Design Spec

**Data:** 2026-04-22
**Plataformas:** Web, iOS, Android
**Stack:** Flutter 3.x / Dart 3.x / Firebase / Riverpod

---

## 1. Visão Geral

Granor é um app de finanças pessoais multi-plataforma construído em Flutter. É uma nova versão do projeto Granor existente (Next.js), sem reaproveitamento de código — apenas o mesmo projeto Firebase e a mesma identidade de produto. O app será criado na pasta `granor-flutter/`.

---

## 2. Estrutura do Projeto

```
granor-flutter/
├── lib/
│   ├── core/
│   │   ├── theme/          # ThemeData claro/escuro, tokens de cor, tipografia
│   │   ├── router/         # go_router — rotas e guards de autenticação
│   │   ├── firebase/       # inicialização Firebase, opções por plataforma
│   │   └── utils/          # formatadores BRL, datas pt-BR, helpers
│   ├── features/
│   │   ├── auth/
│   │   │   ├── data/       # FirebaseAuthRepository
│   │   │   ├── domain/     # AppUser model, AuthRepository interface
│   │   │   └── presentation/
│   │   ├── accounts/
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   ├── credit_cards/
│   │   ├── transactions/
│   │   ├── categories/
│   │   ├── budgets/
│   │   ├── savings_goals/
│   │   ├── reports/
│   │   └── settings/
│   ├── shared/
│   │   ├── widgets/        # AppScaffold, FAB menu, MonthSelector, etc.
│   │   └── models/         # modelos compartilhados entre features
│   └── main.dart
├── test/
├── pubspec.yaml
└── firebase.json
```

### Pacotes principais

| Pacote | Versão | Uso |
|--------|--------|-----|
| `flutter_riverpod` + `riverpod_annotation` | latest | Estado e injeção de dependência |
| `go_router` | latest | Navegação declarativa responsiva |
| `firebase_auth` | latest | Autenticação |
| `google_sign_in` | latest | Login com Google |
| `cloud_firestore` | latest | Banco de dados com cache offline |
| `fl_chart` | latest | Gráficos (linha, área, barras) |
| `intl` | latest | Formatação BRL e datas pt-BR |
| `freezed` + `json_serializable` | latest | Models imutáveis com copyWith |
| `flutter_animate` | latest | Animações fluidas |
| `google_fonts` | latest | Fonte Inter |
| `build_runner` | latest | Geração de código (freezed/riverpod) |

---

## 3. Firebase

- **Projeto:** reutilizar o projeto Firebase existente do Granor Next.js (mesma autenticação e Firestore)
- **Autenticação:** email/senha + Google Sign-In
- **Offline:** `FirebaseFirestore.instance.settings` com `persistenceEnabled: true` e `cacheSizeBytes: CACHE_SIZE_UNLIMITED` habilitado na inicialização

### Estrutura Firestore

```
users/{userId}/
  accounts/{id}
  credit_cards/{id}
  categories/{id}
  transactions/{id}
  budgets/{id}
  savings_goals/{id}
  preferences/main     ← documento único
```

### Regras de segurança

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

### Índices compostos necessários

- `transactions`: `(date ASC, type)`
- `transactions`: `(recurrenceId, date ASC)`
- `transactions`: `(creditCardId, date ASC)`

---

## 4. Models (com `freezed`)

```dart
enum AccountType { contaCorrente, poupanca, carteira, investimentos, outro }
enum TransactionType { receita, despesa, transferencia, estornoCartao }
enum RecurrencePeriod { diaria, semanal, mensal, anual }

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

@freezed
class CreditCard with _$CreditCard {
  factory CreditCard({
    required String id,
    required String name,
    required double limit,
    required int closingDay,
    required int dueDay,
    required String defaultAccountId,
    String? color,
  }) = _CreditCard;
  factory CreditCard.fromJson(Map<String, dynamic> json) => _$CreditCardFromJson(json);
}

@freezed
class Category with _$Category {
  factory Category({
    required String id,
    required String name,
    required String type,  // 'income' | 'expense'
    required String icon,
    required String color,
  }) = _Category;
  factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);
}

@freezed
class Recurrence with _$Recurrence {
  factory Recurrence({
    required RecurrencePeriod period,
    required int quantity,
    required int startInstallment,
  }) = _Recurrence;
  factory Recurrence.fromJson(Map<String, dynamic> json) => _$RecurrenceFromJson(json);
}

@freezed
class Transaction with _$Transaction {
  factory Transaction({
    required String id,
    required DateTime date,
    required String description,
    required double amount,
    required TransactionType type,
    required String categoryId,
    @Default(false) bool efetivado,
    String? accountId,
    String? creditCardId,
    String? destinationAccountId,
    String? transferId,
    @Default(false) bool isFixed,
    @Default(false) bool isRecurring,
    Recurrence? recurrence,
    String? recurrenceId,
    DateTime? endDate,
    Map<String, String>? overrides,
  }) = _Transaction;
  factory Transaction.fromJson(Map<String, dynamic> json) => _$TransactionFromJson(json);
}

@freezed
class Budget with _$Budget {
  factory Budget({
    required String id,
    required String categoryId,
    required double amount,
  }) = _Budget;
  factory Budget.fromJson(Map<String, dynamic> json) => _$BudgetFromJson(json);
}

@freezed
class SavingsGoal with _$SavingsGoal {
  factory SavingsGoal({
    required String id,
    required String name,
    required double targetAmount,
    required double currentAmount,
    String? linkedAccountId,
  }) = _SavingsGoal;
  factory SavingsGoal.fromJson(Map<String, dynamic> json) => _$SavingsGoalFromJson(json);
}

@freezed
class UserPreferences with _$UserPreferences {
  factory UserPreferences({
    @Default(true) bool showBalance,
    @Default(false) bool includePreviousMonthBalance,
    @Default(false) bool includeBudgetsInForecast,
    @Default(false) bool includeBudgetsInPastForecast,
    @Default('desc') String transactionSortOrder,
  }) = _UserPreferences;
  factory UserPreferences.fromJson(Map<String, dynamic> json) => _$UserPreferencesFromJson(json);
}
```

---

## 5. Arquitetura de Estado (Riverpod)

### Padrão por feature

```
FirestoreRepository → StreamProvider → AsyncNotifier → Widget
```

### Providers chave

- `authStateProvider` — `StreamProvider` sobre `FirebaseAuth.authStateChanges()`
- `selectedMonthProvider` — `StateProvider<DateTime>` global, compartilhado entre telas
- `accountsProvider` — `StreamProvider<List<Account>>` que escuta Firestore em tempo real
- `accountsNotifierProvider` — `AsyncNotifier` com métodos `create/update/delete`
- `accountBalanceProvider(accountId, month)` — provider derivado, calcula saldo em memória
- `transactionsProvider(month)` — `StreamProvider` com `.family`, re-deriva ao trocar mês
- `budgetsWithSpendingProvider(month)` — combina orçamentos + transações do mês

### Padrão de UI

Todos os providers de lista retornam `AsyncValue<List<T>>`. Widgets usam `.when(data:, loading:, error:)` — garante skeleton loading e empty states consistentes.

---

## 6. Navegação (go_router)

### Breakpoints de layout

| Largura | Layout |
|---------|--------|
| < 600px | Mobile: Drawer + AppBar com hambúrguer |
| 600–1024px | Tablet: NavigationRail colapsado (só ícones) |
| > 1024px | Desktop: Sidebar expandida com nomes + avatar/logout |

`AppScaffold` em `shared/widgets/` detecta o breakpoint e renderiza o layout correto para todas as 9 telas protegidas.

### Rotas

```
/login
/signup
/dashboard            ← redirect padrão após login
/accounts
/credit-cards
/credit-cards/:id     ← detalhes + fatura do cartão
/transactions
/categories
/budgets
/savings-goals
/reports
/settings
```

**Guards:** `redirect` no `go_router` observa `authStateProvider`. Não autenticado → `/login`. Autenticado em `/login` → `/dashboard`.

### Navegador de mês

`selectedMonthProvider` — estado global via Riverpod, exibido no AppBar (mobile) e no topo de cada tela (desktop). Setas `< Março 2025 >` mudam o mês; todos os providers `.family` re-derivam automaticamente.

### FAB Menu

`SpeedDial` customizado com 5 opções em todas as telas protegidas:
- Receita → `TransactionFormSheet(type: receita)`
- Despesa → `TransactionFormSheet(type: despesa)`
- Despesa Cartão → `TransactionFormSheet(type: despesa, forceCard: true)`
- Transferência → `TransactionFormSheet(type: transferencia)`
- Estorno Cartão → `TransactionFormSheet(type: estornoCartao)`

---

## 7. Design System

### Paleta — Tema Escuro (padrão)

| Token | Valor | Uso |
|-------|-------|-----|
| `surface` | `#141414` | Fundo principal |
| `surfaceContainer` | `#1E1E1E` | Cards e painéis |
| `surfaceContainerHigh` | `#2A2A2A` | Inputs, itens de lista |
| `primary` | `#D4845A` | Laranja âmbar — CTAs, destaques |
| `onSurface` | `#E8E6E1` | Texto principal (off-white quente) |
| `onSurfaceVariant` | `#8A8783` | Texto secundário/labels |
| `income` | `#6BBF8A` | Receitas |
| `expense` | `#E07070` | Despesas |
| `transfer` | `#D4A85A` | Transferências |

### Paleta — Tema Claro

| Token | Valor | Uso |
|-------|-------|-----|
| `surface` | `#F7F5F2` | Fundo (off-white quente) |
| `surfaceContainer` | `#FFFFFF` | Cards |
| `surfaceContainerHigh` | `#EDEBE8` | Inputs, separadores |
| `primary` | `#B5693A` | Laranja mais escuro para contraste |
| `onSurface` | `#1A1814` | Texto principal |
| `onSurfaceVariant` | `#6B6864` | Texto secundário |
| `income` | `#3A8F5A` | Receitas |
| `expense` | `#C05050` | Despesas |
| `transfer` | `#B08030` | Transferências |

### Tipografia

- Fonte: **Inter** via `google_fonts`
- Display (saldos): 24–32px, weight 700, letter-spacing −0.5px
- Body: 14–16px, weight 400/500
- Labels: 11–12px, weight 600, letter-spacing 0.06em

### Forma

- Cards: `BorderRadius.circular(16)`
- Dialogs / BottomSheets: `BorderRadius.circular(24)` no topo
- Botões: `BorderRadius.circular(12)`
- Elevação via cor de superfície (Material 3 tonal elevation) — sem sombras excessivas

---

## 8. Telas e Funcionalidades

### Autenticação

**LoginPage:**
- Campo email, senha (toggle show/hide)
- Botão "Entrar", botão "Entrar com Google"
- Link "Criar conta"

**SignupPage:**
- Campo email, senha (mín. 8 chars), confirmar senha
- Botão "Criar conta", botão "Cadastrar com Google"
- Link "Já tenho conta"

Após autenticação → categorias padrão criadas (se primeiro acesso) → `/dashboard`.

### Dashboard

**KPIs (3 cards no topo):**
- Saldo Inicial — saldo efetivado do mês anterior
- Saldo Atual — transações efetivadas do mês selecionado
- Saldo Previsto — inclui pendentes + projeção de orçamentos (se configurado)

**Gráfico de evolução de saldo:**
- `fl_chart` LineChart / AreaChart
- Eixo X: dias do mês
- Linha sólida: saldo efetivado dia a dia
- Linha tracejada: saldo previsto

**Cards de contas:** nome, tipo, saldo atual, saldo previsto. `ignoreInTotals: true` → estilo diferenciado (cinza, opacidade reduzida).

**Cards de cartões:** nome, fatura atual, data vencimento, limite disponível.

**Cards de orçamentos:** categoria, gasto/limite, barra de progresso colorida.

**Gráfico de gastos por categoria:** `fl_chart` BarChart horizontal por categoria de despesa.

### Contas

Lista de contas com saldo atual. CRUD via Dialog/BottomSheet:
- Nome (obrigatório), tipo (enum), saldo inicial (BRL), ignorar nos totais (toggle), cor (seletor)

### Cartões de Crédito

Lista com fatura atual e limite disponível.

**Tela de detalhes (`/credit-cards/:id`):**
- Dados do cartão
- Transações do período da fatura atual agrupadas por data
- Total da fatura
- Botão "Registrar pagamento" → cria transação de pagamento na conta padrão

Formulário: nome, limite, dia fechamento (1–31), dia vencimento (1–31), conta padrão, cor.

### Transações

Lista agrupada por data, ordenação asc/desc configurável nas preferências.

**Card de transação:**
- Ícone da categoria (colorido)
- Descrição + subcategoria
- Valor colorido (verde/vermelho/amarelo)
- Badge "Pendente" se `efetivado: false`
- Badge "Parcela X/Y" para recorrentes

**Ações:** swipe-to-action (mobile) ou menu contextual (desktop) — Editar, Efetivar/Desefetivar, Deletar.

**Formulário de transação:**

Campos dinâmicos por tipo:
- Despesa: conta ou cartão de crédito + dropdown de fatura (se cartão)
- Receita: conta
- Transferência: conta origem + conta destino

Campos comuns: tipo, descrição, valor (BRL), data (DatePicker), categoria, efetivado (toggle).

Recorrência (toggle): periodicidade, quantidade de parcelas, parcela inicial.

Fixo mensal (toggle): projeta virtualmente nos meses futuros sem criar documentos.

Editar/deletar recorrente: Dialog com escopos "Apenas esta" / "Esta e as futuras" / "Todas".

### Categorias

TabBar: Despesas | Receitas. Grid com ícone colorido e nome.

**Categorias padrão criadas no primeiro acesso:**
- Despesas: Alimentação, Transporte, Saúde, Lazer, Moradia, Educação, Compras, Outros
- Receitas: Salário, Freelance, Investimentos, Outros

Formulário: nome, tipo, ícone (seletor), cor (seletor).

### Orçamentos

Lista com barra de progresso por categoria. Formulário: categoria (despesas), valor limite (BRL).

### Metas de Economia

Lista de metas com progresso. Formulário: nome, valor alvo, valor atual, conta vinculada (opcional).

### Relatórios

Filtro por mês herdado do `selectedMonthProvider`.
- BarChart por categoria de despesa
- Gráfico comparativo receitas vs. despesas por período (últimos 6 meses)

### Configurações

- Exibir saldos: toggle (oculta valores com "---")
- Incluir saldo do mês anterior: toggle
- Incluir orçamentos na previsão: toggle
- Ordenação de transações: ascendente / descendente
- Tema: claro / escuro / sistema
- Logout

---

## 9. Regras de Negócio

### Cálculo de saldo (em memória, nunca persiste no Firestore)

```
Saldo Inicial  = saldo efetivado acumulado até fim do mês anterior
Saldo Atual    = Saldo Inicial + receitas efetivadas − despesas efetivadas (mês atual)
Saldo Previsto = Saldo Inicial + todas as transações (efetivadas + pendentes) do mês
                 + projeção orçamentos (se UserPreferences.includeBudgetsInForecast)
```

Contas com `ignoreInTotals: true` excluídas de todos os totais globais.

### Fatura do cartão

```dart
DateTime invoiceMonth(DateTime txDate, int closingDay) =>
  txDate.day <= closingDay ? txDate : DateTime(txDate.year, txDate.month + 1);
```

### Transação fixa mensal

Salva 1 documento com `isFixed: true`. `TransactionRepository` projeta instâncias virtuais para meses futuros na leitura. Ao efetivar uma instância projetada, cria documento real com `overrides` para aquele mês.

### Transação recorrente (parcelas)

Cria N documentos com mesmo `recurrenceId`. Exibe "Parcela X/N". Dialog de edição com 3 escopos:
1. "Apenas esta" — edita/deleta só o documento atual
2. "Esta e as futuras" — edita/deleta do índice atual em diante
3. "Todas" — edita/deleta todos os documentos do `recurrenceId`

### Transferência

Cria 2 documentos vinculados por `transferId`:
- `expense` na conta origem
- `income` na conta destino

Deletar qualquer um deleta o par.

---

## 10. Tratamento de Erros e Offline

- **Erros Firestore:** `SnackBar` com mensagem em pt-BR + botão de retry
- **Offline:** Firestore cache local ativo — app funciona normalmente, sincroniza ao reconectar. Banner sutil indica modo offline.
- **Formulários:** validação inline com mensagens em pt-BR antes de qualquer chamada ao Firestore
- **Loading:** `AsyncValue.when` em todos os providers — skeleton shimmer enquanto carrega, empty state ilustrado quando vazio

---

## 11. Testes

- **Unit:** cálculos de saldo, lógica de fatura do cartão, projeção de fixos mensais
- **Widget:** formulários críticos (TransactionForm, AccountForm, CreditCardForm)
- **Integration:** fluxos de autenticação (login, cadastro, logout, redirect)

---

## 12. Ordem de Implementação

1. Setup Flutter + Firebase (flavorless, configuração por plataforma)
2. Design system (tema, tokens, tipografia)
3. Autenticação (login, cadastro, Google Sign-In, guards)
4. Estrutura de navegação responsiva (AppScaffold, go_router)
5. Models + Firestore repositories (com freezed)
6. CRUD de Contas
7. CRUD de Categorias (com criação de defaults no primeiro acesso)
8. CRUD de Transações (sem recorrência)
9. Dashboard (KPIs + gráficos)
10. CRUD de Cartões de Crédito + tela de detalhes
11. Recorrência e transações fixas mensais
12. CRUD de Orçamentos
13. CRUD de Metas de Economia
14. Relatórios
15. Preferências do usuário
16. Polish: animações, empty states, skeleton loading, suporte offline
17. Testes e ajustes multi-plataforma
