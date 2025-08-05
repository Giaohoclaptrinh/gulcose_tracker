import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/glucose_record.dart';

class ChartsPage extends StatelessWidget {
  final List<GlucoseRecord> records;

  const ChartsPage({super.key, required this.records});

  List<FlSpot> _getChartSpots() {
    final sortedRecords = List<GlucoseRecord>.from(records)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return sortedRecords
        .asMap()
        .entries
        .map((entry) => FlSpot(
      entry.key.toDouble(),
      entry.value.value,
    ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final chartSpots = _getChartSpots();

    return Scaffold(
      appBar: AppBar(title: const Text('Biểu đồ đường huyết')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: chartSpots.isEmpty
            ? const Center(child: Text('Không có dữ liệu để hiển thị'))
            : LineChart(
          LineChartData(
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: true),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (value, meta) {
                    int index = value.toInt();
                    if (index < 0 || index >= records.length) {
                      return const SizedBox.shrink();
                    }
                    final date = records[index].dateTime;
                    return Text(
                      '${date.day}/${date.month}',
                      style: const TextStyle(fontSize: 10),
                    );
                  },
                ),
              ),
            ),
            gridData: FlGridData(show: true),
            borderData: FlBorderData(show: true),
            lineBarsData: [
              LineChartBarData(
                spots: chartSpots,
                isCurved: true,
                color: Colors.blue,
                barWidth: 3,
                dotData: FlDotData(show: true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
