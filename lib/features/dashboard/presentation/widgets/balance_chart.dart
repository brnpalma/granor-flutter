import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/dashboard_providers.dart';
import '../../../../core/utils/currency_formatter.dart';

class BalanceChart extends ConsumerWidget {
  const BalanceChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyData = ref.watch(dailyBalanceProvider);
    final initialBal = ref.watch(initialBalanceProvider);
    final currentBal = ref.watch(totalBalanceProvider);
    final forecastBal = ref.watch(forecastBalanceProvider);

    final spots = dailyData
        .map((d) => FlSpot(d.day.toDouble(), d.balance))
        .toList();

    final double minY = dailyData.isEmpty
        ? 0
        : dailyData.map((d) => d.balance).reduce((a, b) => a < b ? a : b);
    final double maxY = dailyData.isEmpty
        ? 100
        : dailyData.map((d) => d.balance).reduce((a, b) => a > b ? a : b);
    final double padding = (maxY - minY).abs() * 0.15 + 1;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1A1A3E),
              const Color(0xFF2D1B69),
            ],
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // KPIs row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _KpiChip(
                  label: 'Inicial',
                  value: formatBRL(initialBal),
                  isBold: false,
                ),
                _KpiChip(
                  label: 'Saldo',
                  value: formatBRL(currentBal),
                  isBold: true,
                  isLarge: true,
                ),
                _KpiChip(
                  label: 'Previsto',
                  value: formatBRL(forecastBal),
                  isBold: false,
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Chart
            SizedBox(
              height: 120,
              child: spots.isEmpty
                  ? Center(
                      child: Text(
                        'Sem dados',
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    )
                  : LineChart(
                      LineChartData(
                        minY: minY - padding,
                        maxY: maxY + padding,
                        gridData: FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 20,
                              interval: 7,
                              getTitlesWidget: (value, meta) {
                                if (value % 7 != 0 && value != 1) {
                                  return const SizedBox.shrink();
                                }
                                return Text(
                                  value.toInt().toString(),
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 10,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        lineTouchData: LineTouchData(
                          touchTooltipData: LineTouchTooltipData(
                            getTooltipColor: (_) =>
                                const Color(0xFF2D1B69).withOpacity(0.9),
                            getTooltipItems: (spots) => spots
                                .map((s) => LineTooltipItem(
                                      formatBRL(s.y),
                                      const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                      ),
                                    ))
                                .toList(),
                          ),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            spots: spots,
                            isCurved: true,
                            curveSmoothness: 0.3,
                            color: Colors.white,
                            barWidth: 2,
                            dotData: FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.white.withOpacity(0.25),
                                  Colors.white.withOpacity(0.02),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiChip extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final bool isLarge;

  const _KpiChip({
    required this.label,
    required this.value,
    this.isBold = false,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: isLarge ? 18 : 13,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
