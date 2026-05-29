import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/colors.dart';

class SessionChart extends StatelessWidget {
  const SessionChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 25,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Colors.grey[150] ?? Colors.grey[200]!,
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
                interval: 25,
                getTitlesWidget: (value, meta) {
                  String text = '';
                  if (value == 0) text = '0';
                  if (value == 10) text = '10';
                  if (value == 25) text = '25';
                  if (value == 50) text = '50';
                  if (value == 100) text = '100';

                  if (text.isEmpty) return const SizedBox.shrink();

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
                  final months = [
                    'JAN',
                    'FEB',
                    'MAR',
                    'APR',
                    'MAY',
                    'JUN',
                    'JUL'
                  ];
                  final index = value.toInt();
                  if (index >= 0 && index < months.length) {
                    return SideTitleWidget(
                      axisSide: meta.axisSide,
                      space: 8,
                      child: Text(
                        months[index],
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
          maxY: 110,
          // Highlight March vertical line (dotted)
          extraLinesData: ExtraLinesData(
            verticalLines: [
              VerticalLine(
                x: 2,
                color: AppColors.textSecondary.withOpacity(0.4),
                strokeWidth: 1.5,
                dashArray: [4, 4],
              ),
            ],
          ),
          lineTouchData: LineTouchData(
            enabled: true,
            touchTooltipData: LineTouchTooltipData(
              tooltipBgColor: AppColors.greenAccent.withOpacity(0.9),
              tooltipRoundedRadius: 6,
              tooltipBorder: BorderSide.none,
              tooltipPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  return LineTooltipItem(
                    '${spot.y.toInt()}',
                    GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList();
              },
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 100), // JAN
                FlSpot(1, 12),  // FEB
                FlSpot(2, 25),  // MAR (Peak target)
                FlSpot(3, 8),   // APR
                FlSpot(4, 42),  // MAY
                FlSpot(5, 18),  // JUN
                FlSpot(6, 60),  // JUL
              ],
              isCurved: false, // Straight segmented lines as shown in screenshot
              color: const Color(0xFF1B6A47), // Darker green line
              barWidth: 2.5,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  if (spot.x == 2) {
                    return FlDotCirclePainter(
                      radius: 4,
                      color: Colors.black,
                      strokeColor: Colors.white,
                      strokeWidth: 2,
                    );
                  }
                  return FlDotCirclePainter(radius: 0);
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF1B6A47).withOpacity(0.25),
                    const Color(0xFF1B6A47).withOpacity(0.01),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
