// Mood Bar Chart Widget
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MoodBarChart extends StatelessWidget {
  final Map<String, int> moodCounts;

  const MoodBarChart({super.key, required this.moodCounts});

  // Consistent mood colors matching JournalEntryCard
  static const List<Color> _moodColors = [
    Colors.amber,       // happy
    Colors.grey,        // neutral
    Colors.brown,       // tired
    Colors.deepOrange,  // excited
    Colors.blueGrey,    // sad
  ];

  static const List<String> _moodLabels = [
    'Happy', 'Neutral', 'Tired', 'Excited', 'Sad'
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final data = [
      moodCounts['happy'] ?? 0,
      moodCounts['neutral'] ?? 0,
      moodCounts['tired'] ?? 0,
      moodCounts['excited'] ?? 0,
      moodCounts['sad'] ?? 0,
    ];

    final double maxValue = data.isEmpty 
        ? 10 
        : data.reduce((a, b) => a > b ? a : b) * 1.3;

    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: maxValue,
        barTouchData: BarTouchData(enabled: true), // Optional: enable touch for tooltips
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32.h,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= _moodLabels.length) return const Text('');
                return Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Text(
                    _moodLabels[index],
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: colorScheme.onSurface.withAlpha(200),
                    ),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32.w,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: TextStyle(fontSize: 10.sp),
                );
              },
            ),
          ),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: colorScheme.outline.withOpacity(0.1),
              strokeWidth: 1,
            );
          },
        ),
        borderData: FlBorderData(show: false),
        barGroups: data.asMap().entries.map((e) {
          return BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: e.value.toDouble(),
                color: _moodColors[e.key],
                width: 24.w,
                borderRadius: BorderRadius.circular(6.r),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

