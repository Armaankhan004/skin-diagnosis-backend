
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EfficiencyTab extends StatelessWidget {
  const EfficiencyTab({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1200) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                IntrinsicHeight(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          children: [
                             Row(
                               children: [
                                 Expanded(child: _buildMetricCard(title: 'Cash Conversion Cycle', value: 'N/A', subtitle: 'Time to convert resources to cash', infoIcon: true)),
                                 const SizedBox(width: 16),
                                 Expanded(child: _buildMetricCard(title: 'Asset Turnover Ratio', value: '0', subtitle: 'Efficiency of using assets for sales', infoIcon: true)),
                                 const SizedBox(width: 16),
                                 Expanded(child: _buildMetricCard(title: 'Fixed Asset Turnover', value: 'N/A', subtitle: 'Fixed asset utilization', infoIcon: true)),
                                 const SizedBox(width: 16),
                                 Expanded(child: _buildMetricCard(title: 'Inventory Turnover', value: 'N/A', subtitle: 'Times inventory sold per period', infoIcon: true)),
                               ],
                             ),
                             const SizedBox(height: 16),
                             Row(
                               children: [
                                 Expanded(child: _buildMetricCard(title: 'Revenue per Employee', value: 'N/A', subtitle: 'Employee productivity', infoIcon: true)),
                                 const SizedBox(width: 16),
                                 Expanded(child: _buildMetricCard(title: 'Profit per Employee', value: 'N/A', subtitle: 'Employee profitability', infoIcon: true)),
                                 const SizedBox(width: 16),
                                 Expanded(child: _buildMetricCard(title: 'Customer Acquisition Cost', value: 'N/A', subtitle: 'Cost to acquire new customer', infoIcon: true)),
                                 const SizedBox(width: 16),
                                 Expanded(child: _buildMetricCard(title: 'Return on Resources', value: 'N/A', subtitle: 'Return generated per resource', infoIcon: true)),
                               ],
                             ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        flex: 1,
                        child: _buildResourceUtilizationScoreCard(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildOperationalEfficiencyCycleCard(),
                const SizedBox(height: 40),
              ],
            ),
          );
        } else {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildMetricCard(title: 'Cash Conversion Cycle', value: 'N/A', subtitle: 'Time to convert resources to cash', infoIcon: true),
                const SizedBox(height: 16),
                _buildMetricCard(title: 'Asset Turnover Ratio', value: '0', subtitle: 'Efficiency of using assets for sales', infoIcon: true),
                const SizedBox(height: 16),
                _buildMetricCard(title: 'Fixed Asset Turnover', value: 'N/A', subtitle: 'Fixed asset utilization', infoIcon: true),
                const SizedBox(height: 16),
                _buildMetricCard(title: 'Inventory Turnover', value: 'N/A', subtitle: 'Times inventory sold per period', infoIcon: true),
                const SizedBox(height: 16),
                _buildMetricCard(title: 'Revenue per Employee', value: 'N/A', subtitle: 'Employee productivity', infoIcon: true),
                const SizedBox(height: 16),
                _buildMetricCard(title: 'Profit per Employee', value: 'N/A', subtitle: 'Employee profitability', infoIcon: true),
                const SizedBox(height: 16),
                _buildMetricCard(title: 'Customer Acquisition Cost', value: 'N/A', subtitle: 'Cost to acquire new customer', infoIcon: true),
                const SizedBox(height: 16),
                _buildMetricCard(title: 'Return on Resources', value: 'N/A', subtitle: 'Return generated per resource', infoIcon: true),
                const SizedBox(height: 24),
                _buildResourceUtilizationScoreCard(),
                const SizedBox(height: 24),
                _buildOperationalEfficiencyCycleCard(),
                const SizedBox(height: 40),
              ],
            ),
          );
        }
      },
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String subtitle,
    Color subtitleColor = Colors.grey,
    bool infoIcon = false,
    int titleMaxLines = 1,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(child: Text(title, style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 11, fontWeight: FontWeight.w500), maxLines: titleMaxLines, overflow: TextOverflow.ellipsis)),
              if (infoIcon) Icon(Icons.info_outline, size: 14, color: Colors.grey[400]),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              color: const Color(0xFF1E2B58),
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              color: subtitleColor,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardContainer({required Widget child, double? height}) {
    return Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: child,
    );
  }

  Widget _buildResourceUtilizationScoreCard({double? height}) {
    return _buildCardContainer(
      height: height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Text('Resource Utilization Score', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                 decoration: BoxDecoration(
                   color: Colors.orange.withOpacity(0.1),
                   borderRadius: BorderRadius.circular(12),
                   border: Border.all(color: Colors.orange),
                 ),
                 child: Text('Coming Soon', style: GoogleFonts.inter(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          if (height != null) const Spacer() else const SizedBox(height: 24),
          // Placeholder for Gauge Chart as rendered in image
          SizedBox(
            height: 150,
            width: 250,
             child: CustomPaint(
                painter: _GaugePainter(),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('0', style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.red)),
                         Text('Coming Soon', style: GoogleFonts.inter(fontSize: 12, color: Colors.red)),
                      ],
                    ),
                  ),
                ),
             )
          ),
          if (height != null) const Spacer() else const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E2B58), // Dark Blue
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('More details', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOperationalEfficiencyCycleCard({double? height}) {
      return _buildCardContainer(
        height: height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                Text('Operational Efficiency Cycle (days)', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
                 Container(
                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                   decoration: BoxDecoration(
                     color: Colors.orange.withOpacity(0.1),
                     borderRadius: BorderRadius.circular(12),
                     border: Border.all(color: Colors.orange),
                   ),
                   child: Text('Coming Soon', style: GoogleFonts.inter(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 16),
             Wrap(
               alignment: WrapAlignment.center,
               spacing: 16,
               runSpacing: 8,
               children: [
                 _buildLegendItem(const Color(0xFF4285F4), 'AP days'),
                 _buildLegendItem(const Color(0xFF34A853), 'AR Days'),
                 _buildLegendItem(const Color(0xFF1E2B58), 'Cash Conversion Cycle'),
               ],
             ),
             const SizedBox(height: 24),
             AspectRatio(
               aspectRatio: 2.5,
               child: LineChart(
                 LineChartData(
                   gridData: FlGridData(
                     show: true,
                     drawVerticalLine: true,
                     horizontalInterval: 1, // Only 0 and 1
                     verticalInterval: 1,
                     getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                     getDrawingVerticalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                   ),
                   titlesData: FlTitlesData(
                     show: true,
                     rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                     topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                     leftTitles: AxisTitles(
                       axisNameWidget: Text('Days', style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                       axisNameSize: 20,
                       sideTitles: SideTitles(
                         showTitles: true,
                         interval: 1,
                         reservedSize: 30,
                         getTitlesWidget: (value, meta) {
                            if (value == 0 || value == 1) {
                              return Text(value.toInt().toString(), style: const TextStyle(color: Colors.grey, fontSize: 10));
                            }
                            return const SizedBox();
                         },
                       ),
                     ),
                     bottomTitles: AxisTitles(
                        axisNameWidget: Text('Months', style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                        axisNameSize: 20,
                       sideTitles: SideTitles(
                         showTitles: true,
                         interval: 1,
                         getTitlesWidget: (value, meta) {
                            const titles = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                            if (value.toInt() >= 0 && value.toInt() < titles.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(titles[value.toInt()], style: const TextStyle(color: Colors.grey, fontSize: 10)),
                              );
                            }
                            return const SizedBox();
                         },
                       ),
                     ),
                   ),
                   borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[200]!)),
                   minY: 0,
                   maxY: 1,
                   minX: 0,
                   maxX: 5,
                   lineBarsData: [], // Empty data as shown in image
                 ),
               ),
             ),
          ],
        ),
      );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 20, height: 12, color: color), // Rectangle legend as in image
        const SizedBox(width: 8),
        Text(text, style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 12)),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Draw the grey arc background
    final paint = Paint()
      ..color = Colors.grey[200]!
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      3.14, // Start from 180 degrees (PI)
      3.14, // Draw 180 degrees
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
