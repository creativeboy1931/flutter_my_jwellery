import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:my_jwellery/core/constants/string_constent.dart';
import 'package:my_jwellery/features/home/widgets/section_title.dart';

class ProductSalesData {
  final String name;
  final double sales;

  ProductSalesData({required this.name, required this.sales});
}

final List<ProductSalesData> salesData = [
  ProductSalesData(name: "Necklace", sales: 10),
  ProductSalesData(name: "Bracelet", sales: 6),
  ProductSalesData(name: "Watch", sales: 9),
  ProductSalesData(name: "Ring", sales: 5),
  ProductSalesData(name: "Sunglasses", sales: 7),
  ProductSalesData(name: "Purse", sales: 8),
  ProductSalesData(name: "Shoes", sales: 11),
];

class SalesChart extends StatelessWidget {
  final List<ProductSalesData> data;

  const SalesChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final barColor = theme.colorScheme.primary;
    final labelColor = theme.colorScheme.onSurface;

    // Compute max Y with margin
    final maxValue = data
        .map((e) => e.sales)
        .fold(0.0, (a, b) => a > b ? a : b);
    final chartMaxY = (maxValue * 1.2).ceilToDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text("Sales Report", style: theme.textTheme.titleLarge),
        ),
        const SizedBox(height: 12),
        AspectRatio(
          aspectRatio: 1.5,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: chartMaxY,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    // tooltipBgColor: theme.colorScheme.surface,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final product = data[group.x];
                      return BarTooltipItem(
                        '${product.name}\nSales: ${product.sales}',
                        TextStyle(
                          color: labelColor,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 60,
                      interval: 1,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= data.length) {
                          return const SizedBox.shrink();
                        }
                        return SideTitleWidget(
                          meta: meta,
                          space: 8,
                          angle: -0.5,
                          child: Text(
                            data[index].name,
                            style: TextStyle(color: labelColor, fontSize: 11),
                            textAlign: TextAlign.center,
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(color: labelColor, fontSize: 10),
                        );
                      },
                      interval: chartMaxY / 5,
                    ),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(show: true, drawVerticalLine: false),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    left: BorderSide(color: labelColor),
                    bottom: BorderSide(color: labelColor),
                  ),
                ),
                barGroups: data.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final item = entry.value;
                  return BarChartGroupData(
                    x: idx,
                    barRods: [
                      BarChartRodData(
                        toY: item.sales,
                        width: 18,
                        borderRadius: BorderRadius.circular(4),
                        color: barColor,
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: chartMaxY,
                          color: theme.dividerColor.withOpacity(0.1),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
