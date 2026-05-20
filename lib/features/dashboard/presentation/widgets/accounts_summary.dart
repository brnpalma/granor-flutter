import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/dashboard_providers.dart';
import '../../../../core/utils/currency_formatter.dart';

class AccountsSummary extends ConsumerWidget {
  const AccountsSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(accountsWithBalanceProvider);
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    if (items.isEmpty) return const SizedBox.shrink();

    double totalCurrent = 0;
    double totalForecast = 0;
    for (final item in items) {
      if (!item.account.ignoreInTotals) {
        totalCurrent += item.currentBalance;
        totalForecast += item.forecastBalance;
      }
    }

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
                  child: Text('Contas',
                      style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.open_in_new, size: 18),
                  onPressed: () => context.go('/accounts'),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          sep,
          // Account list
          ...items.expandIndexed((index, item) {
            final acc = item.account;
            final color = acc.color != null ? _parseColor(acc.color!) : cs.primary;
            return [
              if (index > 0) sep,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.account_balance, color: color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(acc.name,
                              style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
                          Text('Previsto',
                              style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(formatBRL(item.currentBalance),
                            style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                        Text(formatBRL(item.forecastBalance),
                            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                      ],
                    ),
                  ],
                ),
              ),
            ];
          }),
          // Total row — highlighted background
          Container(
            color: cs.surfaceContainerHigh,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            child: Row(
              children: [
                Expanded(
                  child: Text('Total',
                      style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(formatBRL(totalCurrent),
                        style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                    Text(formatBRL(totalForecast),
                        style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _parseColor(String hex) {
    try {
      return Color(int.parse('0xFF$hex'));
    } catch (_) {
      return Colors.grey;
    }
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
