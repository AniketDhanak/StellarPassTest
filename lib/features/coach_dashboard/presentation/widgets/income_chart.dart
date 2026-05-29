import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/colors.dart';

class IncomeChart extends StatelessWidget {
  const IncomeChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 200,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Colors.grey[200]!,
                strokeWidth: 1,
                dashArray: [5, 5],
              );
            },
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 200,
                getTitlesWidget: (value, meta) {
                  String text = '';
                  if (value == 0) {
                    text = '10';
                  } else if (value == 200) {
                    text = '50';
                  } else if (value == 400) {
                    text = '100';
                  } else if (value == 600) {
                    text = '150';
                  } else if (value == 800) {
                    text = '500';
                  } else if (value == 1000) {
                    text = '16+'; // or 1k+ as in layout
                  }
                  return SideTitleWidget(
                    axisSide: meta.axisSide,
                    child: Text(
                      text,
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        color: AppColors.textSecondary.withOpacity(0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                },
                reservedSize: 28,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final dates = [
                    '01-04',
                    '02-04',
                    '03-04',
                    '04-04',
                    '05-04',
                    '06-04',
                    '07-04'
                  ];
                  final index = value.toInt();
                  if (index >= 0 && index < dates.length) {
                    return SideTitleWidget(
                      axisSide: meta.axisSide,
                      space: 8,
                      child: Text(
                        dates[index],
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          color: AppColors.textSecondary.withOpacity(0.7),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
                reservedSize: 24,
                interval: 1,
              ),
            ),
          ),
          borderData: FlBorderData(
            show: false,
          ),
          minX: 0,
          maxX: 6,
          minY: 0,
          maxY: 1050,
          lineTouchData: LineTouchData(
            enabled: true,
            touchTooltipData: LineTouchTooltipData(
              tooltipBgColor: Colors.white,
              tooltipRoundedRadius: 8,
              tooltipBorder: BorderSide(color: Colors.grey[200]!, width: 1),
              tooltipPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  if (spot.barIndex == 0) {
                    // Green curve tooltip (index 4 is the peak point 05-04)
                    if (spot.x.toInt() == 4) {
                      return LineTooltipItem(
                        'Rp 225.000\n7 days ago',
                        GoogleFonts.outfit(
                          color: AppColors.textDark,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    }
                    return LineTooltipItem(
                      'Rp ${(spot.y * 225).toInt()}',
                      GoogleFonts.outfit(
                        color: AppColors.textDark,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }
                  return null;
                }).toList();
              },
            ),
          ),
          lineBarsData: [
            // Green Main Line
            LineChartBarData(
              spots: const [
                FlSpot(0, 180), // 01-04
                FlSpot(1, 360), // 02-04
                FlSpot(2, 220), // 03-04
                FlSpot(3, 490), // 04-04
                FlSpot(4, 820), // 05-04 (Peak)
                FlSpot(5, 500), // 06-04
                FlSpot(6, 495), // 07-04
              ],
              isCurved: true,
              color: AppColors.greenAccent,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  if (spot.x == 4) {
                    return FlDotCirclePainter(
                      radius: 5,
                      color: Colors.white,
                      strokeColor: AppColors.greenAccent,
                      strokeWidth: 3,
                    );
                  }
                  return FlDotCirclePainter(radius: 0);
                },
              ),
              belowBarData: BarAreaData(show: false),
            ),
            // Gray Comparison Line
            LineChartBarData(
              spots: const [
                FlSpot(0, 100),
                FlSpot(1, 240),
                FlSpot(2, 105),
                FlSpot(3, 220),
                FlSpot(4, 250),
                FlSpot(5, 180),
                FlSpot(6, 175),
              ],
              isCurved: true,
              color: Colors.grey[300]!,
              barWidth: 1.5,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(show: false),
            ),
          ],
        ),
      ),
    );
  }
}
