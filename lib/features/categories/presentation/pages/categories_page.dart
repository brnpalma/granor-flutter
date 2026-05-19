import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/categories_providers.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/skeleton_card.dart';

class CategoriesPage extends ConsumerWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catAsync = ref.watch(categoriesProvider);
    return catAsync.when(
      loading: () => ListView.builder(
        itemCount: 6,
        itemBuilder: (_, __) => const SkeletonCard(),
      ),
      error: (e, _) => Center(child: Text('Erro: $e')),
      data: (cats) {
        if (cats.isEmpty) {
          return const EmptyState(
            icon: Icons.label_outline,
            title: 'Sem categorias',
            subtitle: 'Crie categorias para organizar suas transações.',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: cats.length,
          itemBuilder: (_, i) => Card(
            child: ListTile(
              leading: const Icon(Icons.label_outline),
              title: Text(cats[i].name),
              subtitle: Text(cats[i].type == 'income' ? 'Receita' : 'Despesa'),
            ),
          ),
        );
      },
    );
  }
}
