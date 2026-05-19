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
    final colorScheme = Theme.of(context).colorScheme;

    if (items.isEmpty) return const SizedBox.shrink();

    return Card(
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Orçamentos',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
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
          const Divider(height: 1),
          // Budget list
          ...items.map((item) {
            final isOverBudget = item.pct >= 1.0;
            final progressColor = isOverBudget
                ? Theme.of(context).colorScheme.error
                : item.categoryColor;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: item.categoryColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              _iconFor(item.categoryIcon),
                              color: item.categoryColor,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.categoryName,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  'de ${formatBRL(item.budget.amount)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                formatBRL(item.spent),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: isOverBudget
                                          ? colorScheme.error
                                          : null,
                                    ),
                              ),
                              Text(
                                '${(item.pct * 100).toStringAsFixed(0)}%',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: isOverBudget
                                          ? colorScheme.error
                                          : colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: item.pct,
                          minHeight: 4,
                          backgroundColor:
                              colorScheme.surfaceContainerHighest,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(progressColor),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, indent: 16),
              ],
            );
          }),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}
