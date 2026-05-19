import 'package:flutter/material.dart';
import '../../../../shared/widgets/empty_state.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.bar_chart_outlined,
      title: 'Relatórios',
      subtitle: 'Gráficos e análises aparecerão aqui.',
    );
  }
}
