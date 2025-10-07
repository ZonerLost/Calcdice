import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class NutrientBarChart extends StatelessWidget {
  const NutrientBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

    // Example nutrient data for each day
    final carbs = [2.0, 2.0, 2.0, 2.0, 2.0, 1.5, 2.0];
    final proteins = [6.0, 6.0, 6.0, 6.0, 6.0, 6.5, 6.0];
    final fats = [2.0, 2.0, 2.0, 2.0, 2.0, 2.0, 2.0];

    const double gap = 0.3; // 👈 Small transparent gap

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric( vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: const [
              _LegendItem(color: Color(0xFF7BB661), label: "Carbs"),
              SizedBox(width: 12),
              _LegendItem(color: Color(0xFFF7934C), label: "Proteins"),
              SizedBox(width: 12),
              _LegendItem(color: Color(0xFFC8A2C8), label: "Fats"),
            ],
          ),
        ),
        const SizedBox(height: 10),
        AspectRatio(
          aspectRatio: 1.7,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final index = value.toInt();
                      if (index < days.length) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            days[index],
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
              ),

              // ✅ Separate rounded rods for each nutrient (like your image)
              barGroups: [
                for (int i = 0; i < days.length; i++)
                  BarChartGroupData(
                    x: i,
                    barsSpace: 0,
                    groupVertically: true,
                    barRods: [
                      // Carbs (bottom)
                      BarChartRodData(
                        toY: carbs[i],
                        color: const Color(0xFF7BB661),
                        width: 20,
                        borderRadius: const BorderRadius.all(Radius.circular(6)),
                      ),
                      BarChartRodData(
                        fromY: carbs[i] + gap,
                        toY: carbs[i] + gap + proteins[i],
                        color: const Color(0xFFF7934C),
                        width: 20,
                        borderRadius: const BorderRadius.all(Radius.circular(6)),
                      ),
                      BarChartRodData(
                        fromY: carbs[i] + gap + proteins[i] + gap,
                        toY: carbs[i] + gap + proteins[i] + gap + fats[i],
                        color: const Color(0xFFC8A2C8),
                        width: 20,
                        borderRadius: const BorderRadius.all(Radius.circular(6)),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
