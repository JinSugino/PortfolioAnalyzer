import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StockLineChartWidget extends StatelessWidget {
  final List<FlSpot> spots;
  final List<String> dates;

  const StockLineChartWidget({
    Key? key,
    required this.spots,
    required this.dates,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (spots.isEmpty) {
      return const Center(child: Text("グラフデータがありません"));
    }

    // intervalを計算
    final dataLength = dates.length;
    final interval = (dataLength / 8).ceilToDouble();

    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              interval: interval,
              getTitlesWidget: (value, meta) {
                int index = value.toInt();
                if (index < 0 || index >= dates.length) return const Text('');
                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  child: Text(
                    dates[index].substring(5),
                    style: const TextStyle(fontSize: 10),
                  ),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: true),
        gridData: FlGridData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: Colors.blue,
            dotData: FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: Colors.blue.withAlpha((0.3 * 255).toInt()),
            ),
            showingIndicators: [0],
          ),
        ],
        lineTouchData: LineTouchData(
          enabled: true,
          touchTooltipData: LineTouchTooltipData(
            tooltipBgColor: Colors.white,
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final xIndex = spot.x.toInt();
                final date = (xIndex >= 0 && xIndex < dates.length) ? dates[xIndex] : '';
                final price = spot.y.toStringAsFixed(2);
                return LineTooltipItem(
                  '$date\n¥$price',
                  const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                );
              }).toList();
            },
          ),
        ),
      ),
    );
  }
}
