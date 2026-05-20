import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/dashboard_providers.dart';
import '../../../../core/utils/currency_formatter.dart';

class CreditCardsSummary extends ConsumerWidget {
  const CreditCardsSummary({super.key});

  static const _monthNames = [
    'JAN', 'FEV', 'MAR', 'ABR', 'MAI', 'JUN',
    'JUL', 'AGO', 'SET', 'OUT', 'NOV', 'DEZ',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(creditCardsWithInvoiceProvider);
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
                  child: Text('Cartões de crédito',
                      style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.open_in_new, size: 18),
                  onPressed: () => context.go('/credit-cards'),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
          sep,
          // Card list
          ...items.expandIndexed((index, item) {
            final card = item.card;
            final color = card.color != null ? _parseColor(card.color!) : cs.secondary;
            final isPaid = item.invoiceTotal == 0;
            final dueStr =
                '${item.dueDate.day.toString().padLeft(2, '0')} DE ${_monthNames[item.dueDate.month - 1]}.';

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
                      child: Icon(Icons.credit_card, color: color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(card.name.toUpperCase(),
                              style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
                          Text('Vencimento',
                              style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            if (isPaid) ...[
                              const Icon(Icons.check_circle,
                                  color: Color(0xFF6BBF8A), size: 14),
                              const SizedBox(width: 4),
                            ],
                            Text(
                              formatBRL(item.invoiceTotal),
                              style: tt.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: isPaid ? const Color(0xFF6BBF8A) : null,
                              ),
                            ),
                          ],
                        ),
                        Text(dueStr,
                            style: tt.labelSmall?.copyWith(color: cs.onSurfaceVariant)),
                      ],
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
