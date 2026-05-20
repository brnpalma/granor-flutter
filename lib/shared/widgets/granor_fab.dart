import 'package:flutter/material.dart';
import '../../features/transactions/presentation/widgets/transaction_form_sheet.dart';
import '../../shared/models/enums.dart';

class GranorFab extends StatefulWidget {
  const GranorFab({super.key});

  @override
  State<GranorFab> createState() => _GranorFabState();
}

class _GranorFabState extends State<GranorFab>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  late AnimationController _ctrl;
  late Animation<double> _rotate;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _rotate = Tween<double>(begin: 0, end: 0.125).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    _open ? _ctrl.forward() : _ctrl.reverse();
  }

  void _openSheet(BuildContext context, TransactionType type) {
    _toggle();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => TransactionFormSheet(initialType: type),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final items = [
      (icon: Icons.arrow_downward, label: 'Receita', type: TransactionType.receita, color: const Color(0xFF6BBF8A)),
      (icon: Icons.arrow_upward, label: 'Despesa', type: TransactionType.despesa, color: const Color(0xFFE07070)),
      (icon: Icons.credit_card, label: 'Desp. Cartão', type: TransactionType.despesa, color: const Color(0xFFE07070)),
      (icon: Icons.swap_horiz, label: 'Transferência', type: TransactionType.transferencia, color: const Color(0xFFD4A85A)),
      (icon: Icons.undo, label: 'Estorno', type: TransactionType.estornoCartao, color: const Color(0xFFD4A85A)),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_open)
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(item.label,
                          style: Theme.of(context).textTheme.bodyMedium),
                    ),
                    const SizedBox(width: 8),
                    FloatingActionButton.small(
                      heroTag: item.label,
                      backgroundColor: item.color,
                      onPressed: () => _openSheet(context, item.type),
                      child: Icon(item.icon, color: Colors.white, size: 18),
                    ),
                  ],
                ),
              )),
        FloatingActionButton(
          heroTag: 'main_fab',
          backgroundColor: primary,
          onPressed: _toggle,
          child: RotationTransition(
            turns: _rotate,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}
