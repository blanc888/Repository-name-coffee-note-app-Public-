
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:hive/hive.dart';
import '../models/brew_record.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<BrewRecord>('records');
    final list = box.values.toList();

    return Padding(
      padding: EdgeInsets.all(16),
      child: LineChart(LineChartData(
        lineBarsData: [
          LineChartBarData(
            spots: List.generate(list.length, (i) =>
              FlSpot(i.toDouble(), list[i].score.toDouble()))
          )
        ]
      )),
    );
  }
}
