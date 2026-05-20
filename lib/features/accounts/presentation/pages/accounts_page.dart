import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/accounts_providers.dart';
import '../widgets/account_form_sheet.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/skeleton_card.dart';

void _openAccountSheet(BuildContext context, {account}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => AccountFormSheet(existing: account),
  );
}

class AccountsPage extends ConsumerWidget {
  const AccountsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(accountsProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
          child: Row(
            children: [
              Text('Contas',
                  style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _openAccountSheet(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Nova conta'),
              ),
            ],
          ),
        ),
        Expanded(
          child: accountsAsync.when(
            loading: () => ListView.builder(
              itemCount: 5,
              itemBuilder: (_, __) => const SkeletonCard(),
            ),
            error: (e, _) => Center(child: Text('Erro: $e')),
            data: (accounts) {
              if (accounts.isEmpty) {
                return const EmptyState(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'Nenhuma conta',
                  subtitle: 'Adicione uma conta para começar.',
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: accounts.length,
                itemBuilder: (context, index) {
                  final account = accounts[index];
                  return Card(
                    child: ListTile(
                      leading:
                          const Icon(Icons.account_balance_wallet_outlined),
                      title: Text(account.name),
                      subtitle: Text(account.type.label),
                      trailing: IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        tooltip: 'Editar',
                        onPressed: () => _openAccountSheet(context,
                            account: account),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
