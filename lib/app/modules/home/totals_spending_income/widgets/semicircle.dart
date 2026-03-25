import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CategoryGaugeChart extends StatelessWidget {
  final Map<String, double> data;

  const CategoryGaugeChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();

    final total = data.values.fold(0.0, (sum, val) => sum + val);

    final colors = [
      Colors.blue.shade900,
      Colors.blue.shade800,
      Colors.blue.shade700,
      Colors.blue.shade600,
      Colors.blue.shade500,
      Colors.blue.shade400,
      Colors.blue.shade300,
      Colors.blue.shade200,
      Colors.blue.shade100,
    ];

    final List<_CategoryData> chartData = [];
    int i = 0;

    data.forEach((key, value) {
      final percent = total > 0 ? (value / total * 100) : 0.0;
      chartData.add(_CategoryData(
        key,
        value,
        percent,
        colors[i % colors.length],
      ));
      i++;
    });

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 400,
          height: 200,
          decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.circular(20),
              color: Color(0xffF5F6F7)
          ),
          child: SfCircularChart(
            margin: EdgeInsets.zero,
            series: <CircularSeries>[
              DoughnutSeries<_CategoryData, String>(
                dataSource: chartData,
                xValueMapper: (_CategoryData data, _) => data.category,
                yValueMapper: (_CategoryData data, _) => data.amount,
                pointColorMapper: (_CategoryData data, _) => data.color,
                innerRadius: '60%',
                startAngle: 270,
                endAngle: 90,
                dataLabelMapper: (_CategoryData data, _) =>
                '${data.category} (${data.percent.toStringAsFixed(1)}%)',
                dataLabelSettings: const DataLabelSettings(
                  isVisible: true,
                  labelPosition: ChartDataLabelPosition.outside,
                  textStyle: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        // Legend / details below the chart
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: chartData
              .map((e) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                color: e.color,
              ),
              const SizedBox(width: 4),
              Text(
                '${e.category}: ${e.percent.toStringAsFixed(1)}% (${e.amount.toStringAsFixed(2)})',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ))
              .toList(),
        ),
      ],
    );
  }
}

class _CategoryData {
  final String category;
  final double amount;
  final double percent;
  final Color color;

  _CategoryData(this.category, this.amount, this.percent, this.color);
}
