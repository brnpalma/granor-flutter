import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/dashboard_providers.dart';
import '../../../../core/utils/currency_formatter.dart';

const _iconMap = <String, IconData>{
  'restaurant': Icons.restaurant,
  'fastfood': Icons.fastfood,
  'local_cafe': Icons.local_cafe,
  'local_bar': Icons.local_bar,
  'directions_car': Icons.directions_car,
  'car': Icons.directions_car,
  'local_gas_station': Icons.local_gas_station,
  'directions_bus': Icons.directions_bus,
  'flight': Icons.flight,
  'home': Icons.home,
  'house': Icons.house,
  'apartment': Icons.apartment,
  'shopping_cart': Icons.shopping_cart,
  'shopping_bag': Icons.shopping_bag,
  'store': Icons.store,
  'health_and_safety': Icons.health_and_safety,
  'local_hospital': Icons.local_hospital,
  'medical_services': Icons.medical_services,
  'fitness_center': Icons.fitness_center,
  'school': Icons.school,
  'book': Icons.book,
  'sports_esports': Icons.sports_esports,
  'movie': Icons.movie,
  'music_note': Icons.music_note,
  'beach_access': Icons.beach_access,
  'phone': Icons.phone,
  'phone_android': Icons.phone_android,
  'computer': Icons.computer,
  'wifi': Icons.wifi,
  'bolt': Icons.bolt,
  'water_drop': Icons.water_drop,
  'pets': Icons.pets,
  'child_care': Icons.child_care,
  'work': Icons.work,
  'business': Icons.business,
  'attach_money': Icons.attach_money,
  'savings': Icons.savings,
  'credit_card': Icons.credit_card,
  'account_balance': Icons.account_balance,
  'trending_up': Icons.trending_up,
  'star': Icons.star,
  'favorite': Icons.favorite,
  'gift': Icons.card_giftcard,
  'card_giftcard': Icons.card_giftcard,
  'category': Icons.category,
  'more_horiz': Icons.more_horiz,
};

IconData _iconFor(String name) => _iconMap[name] ?? Icons.label_outline;

class BudgetsSummary extends ConsumerWidget {
  const BudgetsSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(budgetsWithSpendingProvider);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    if (items.isEmpty) return const SizedBox.shrink();

    final sep = Divider(height: 1, thickness: 1, color: cs.onSurface.withValues(alpha: 0.06));

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text('Orçamentos',
                      style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.open_in_new, size: 18),
                  onPressed: () => context.go('/budgets'),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          sep,
          // Budget list
          ...items.expandIndexed((index, item) {
            final isOver = item.pct >= 1.0;
            final barColor = isOver ? cs.error : item.categoryColor;

            return [
              if (index > 0) sep,
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 11, 16, 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: item.categoryColor.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(_iconFor(item.categoryIcon),
                              color: item.categoryColor, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.categoryName,
                                  style: tt.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w500)),
                              Text('de ${formatBRL(item.budget.amount)}',
                                  style: tt.labelSmall
                                      ?.copyWith(color: cs.onSurfaceVariant)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(formatBRL(item.spent),
                                style: tt.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: isOver ? cs.error : null)),
                            Text('${(item.pct * 100).toStringAsFixed(0)}%',
                                style: tt.labelSmall?.copyWith(
                                    color: isOver
                                        ? cs.error
                                        : cs.onSurfaceVariant)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: item.pct,
                        minHeight: 3,
                        backgroundColor: cs.onSurface.withValues(alpha: 0.08),
                        valueColor: AlwaysStoppedAnimation<Color>(barColor),
                      ),
                    ),
                  ],
                ),
              ),
            ];
          }),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

extension _IterableExtension<T> on Iterable<T> {
  Iterable<R> expandIndexed<R>(Iterable<R> Function(int index, T element) f) sync* {
    var i = 0;
    for (final e in this) {
      yield* f(i++, e);
    }
  }
}
