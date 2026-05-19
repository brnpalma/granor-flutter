import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/credit_cards_providers.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/skeleton_card.dart';

class CreditCardsPage extends ConsumerWidget {
  const CreditCardsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardsAsync = ref.watch(creditCardsProvider);
    return cardsAsync.when(
      loading: () => ListView.builder(
        itemCount: 4,
        itemBuilder: (_, __) => const SkeletonCard(height: 80),
      ),
      error: (e, _) => Center(child: Text('Erro: $e')),
      data: (cards) {
        if (cards.isEmpty) {
          return const EmptyState(
            icon: Icons.credit_card_outlined,
            title: 'Nenhum cartão',
            subtitle: 'Adicione um cartão de crédito.',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: cards.length,
          itemBuilder: (context, index) {
            final card = cards[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.credit_card_outlined),
                title: Text(card.name),
                subtitle: Text('Limite: R\$ ${card.limit.toStringAsFixed(2)}'),
              ),
            );
          },
        );
      },
    );
  }
}
