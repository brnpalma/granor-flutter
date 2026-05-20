import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/categories_providers.dart';
import '../widgets/category_form_sheet.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/skeleton_card.dart';

void _openCategorySheet(BuildContext context, {cat}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => CategoryFormSheet(existing: cat),
  );
}

class CategoriesPage extends ConsumerWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catAsync = ref.watch(categoriesProvider);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
          child: Row(
            children: [
              Text('Categorias',
                  style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _openCategorySheet(context),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Nova categoria'),
              ),
            ],
          ),
        ),
        Expanded(
          child: catAsync.when(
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
                    subtitle:
                        Text(cats[i].type == 'income' ? 'Receita' : 'Despesa'),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: 'Editar',
                      onPressed: () =>
                          _openCategorySheet(context, cat: cats[i]),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
