
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ProfitabilityTab extends StatelessWidget {
  const ProfitabilityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1200) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildTopSection(context),
                const SizedBox(height: 24),
                _buildBottomSection(context),
                const SizedBox(height: 40),
              ],
            ),
          );
        } else {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildMobileTopSection(context),
                const SizedBox(height: 24),
                _buildMarginsTrendCard(),
                const SizedBox(height: 24),
                _buildIncomeVsExpensesCard(),
                const SizedBox(height: 40),
              ],
            ),
          );
        }
      },
    );
  }

  Widget _buildTopSection(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: _buildMetricCard(title: 'Gross Profit Margin', value: '100.0%', subtitle: 'Direct Profitability', infoIcon: true)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMetricCard(title: 'Operating Margin', value: '-2251.95%', subtitle: 'Core business profit', infoIcon: true)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMetricCard(title: 'EBITDA Margin', value: 'N/A', subtitle: 'Cash flow profitability', infoIcon: true)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMetricCard(title: 'Net Profit Margin', value: '-2251.95%', subtitle: 'Final profitability', infoIcon: true)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildMetricCard(title: 'Return on Equity (ROE)', value: 'N/A', subtitle: 'Shareholder return', infoIcon: true)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMetricCard(title: 'Return on Assets (ROA)', value: 'N/A', subtitle: 'Asset efficiency', infoIcon: true)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMetricCard(title: 'Return on Invested Capital (ROIC)', value: 'N/A', subtitle: 'Capital efficiency', infoIcon: true, titleMaxLines: 2)),
                    const SizedBox(width: 16),
                    Expanded(child: _buildMetricCard(title: 'Average Returns', value: 'N/A', subtitle: 'Average Returns', infoIcon: true)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            flex: 1,
            child: _buildRevenueByClientCard(),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileTopSection(BuildContext context) {
    return Column(
      children: [
        _buildMetricCard(title: 'Gross Profit Margin', value: '100.0%', subtitle: 'Direct Profitability', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Operating Margin', value: '-2251.95%', subtitle: 'Core business profit', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'EBITDA Margin', value: 'N/A', subtitle: 'Cash flow profitability', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Net Profit Margin', value: '-2251.95%', subtitle: 'Final profitability', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Return on Equity (ROE)', value: 'N/A', subtitle: 'Shareholder return', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Return on Assets (ROA)', value: 'N/A', subtitle: 'Asset efficiency', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Return on Invested Capital (ROIC)', value: 'N/A', subtitle: 'Capital efficiency', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Average Returns', value: 'N/A', subtitle: 'Average Returns', infoIcon: true),
        const SizedBox(height: 24),
        _buildRevenueByClientCard(height: 300),
      ],
    );
  }

  Widget _buildBottomSection(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _buildMarginsTrendCard()),
          const SizedBox(width: 24),
          Expanded(child: _buildIncomeVsExpensesCard()),
        ],
      ),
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
              Flexible(
                child: Text(
                  title,
                  style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 11, fontWeight: FontWeight.w500),
                  maxLines: titleMaxLines,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (infoIcon) Icon(Icons.info_outline, size: 14, color: Colors.grey[400]),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              color: const Color(0xFF1E2B58),
              fontSize: 24, // Matches the large text in design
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

  Widget _buildRevenueByClientCard({double? height}) {
    return _buildCardContainer(
      height: height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Revenue by Client',
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 0,
                        centerSpaceRadius: 50,
                        sections: [
                          PieChartSectionData(
                            color: const Color(0xFF4285F4),
                            value: 100,
                            title: '',
                            radius: 30,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 12, height: 12, color: const Color(0xFF4285F4)),
                      const SizedBox(width: 8),
                      Flexible(
                          child: Text('hettinger', style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 12))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarginsTrendCard() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Profitability Margins Trend',
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 8,
            children: [
              _buildLegendWithCircle(Colors.purple, 'Gross Margin (%)'),
              _buildLegendWithCircle(Colors.blue, 'Operating Margin (%)'),
              _buildLegendWithCircle(Colors.teal, 'Net Margin (%)'),
            ],
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.5,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  horizontalInterval: 20,
                  verticalInterval: 1,
                  getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                  getDrawingVerticalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    axisNameWidget: Text('Percentage', style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                    axisNameSize: 20,
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      interval: 20,
                      getTitlesWidget: (value, meta) {
                        return Text('${value.toInt()}%', style: const TextStyle(color: Colors.grey, fontSize: 10));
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
                         const titles = ['Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec', 'Jan'];
                         if (value.toInt() >= 0 && value.toInt() < titles.length) {
                           return Padding(
                             padding: const EdgeInsets.only(top: 8.0),
                             child: Text(titles[value.toInt()], style: const TextStyle(color: Colors.grey, fontSize: 10)),
                           );
                         }
                         return const SizedBox();
                      },
                      reservedSize: 30,
                    ),
                  ),
                ),
                borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[200]!)),
                minY: -100,
                maxY: 100,
                lineBarsData: [
                  // Gross Margin (Purple)
                  LineChartBarData(
                    spots: const [
                       FlSpot(0, 0), FlSpot(1, 0), FlSpot(2, 0), FlSpot(3, 0), FlSpot(4, 0),
                       FlSpot(5, 0), FlSpot(6, 10), FlSpot(7, 100), FlSpot(8, 0), FlSpot(9, 0),
                    ],
                    isCurved: true,
                    color: Colors.purple,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                  ),
                  // Operating Margin (Blue)
                  LineChartBarData(
                    spots: const [
                       FlSpot(0, 0), FlSpot(1, 0), FlSpot(2, 0), FlSpot(3, 0), FlSpot(4, 0),
                       FlSpot(5, 0), FlSpot(6, -10), FlSpot(7, -90), FlSpot(8, 0), FlSpot(9, 0),
                    ],
                    isCurved: true,
                    color: Colors.blue,
                    barWidth: 3,
                     dotData: const FlDotData(show: true),
                  ),
                  // Net Margin (Teal) - Assuming flat or similar
                  LineChartBarData(
                     spots: const [
                       FlSpot(0, 0), FlSpot(1, 0), FlSpot(2, 0), FlSpot(3, 0), FlSpot(4, 0),
                       FlSpot(5, 0), FlSpot(6, 0), FlSpot(7, 0), FlSpot(8, 0), FlSpot(9, 0),
                    ],
                    isCurved: true,
                    color: Colors.teal,
                    barWidth: 3,
                     dotData: const FlDotData(show: true),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIncomeVsExpensesCard() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Income vs Expenses',
              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 8,
            children: [
              _buildLegendWithCircle(Colors.teal, 'Total Income'),
              _buildLegendWithCircle(const Color(0xFF1E2B58), 'Total Expenses'),
            ],
          ),
           const SizedBox(height: 24),
           AspectRatio(
            aspectRatio: 1.5,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                  getDrawingVerticalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    axisNameWidget: Text('Amount (₹)', style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                    axisNameSize: 20,
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 50,
                      interval: 10000,
                      getTitlesWidget: (value, meta) {
                        final formatter = NumberFormat.compactCurrency(locale: 'en_IN', symbol: '₹');
                        return Text(formatter.format(value), style: const TextStyle(color: Colors.grey, fontSize: 9));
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
                         const titles = ['Jun 2025', 'Jul 2025', 'Aug 2025', 'Sep 2025', 'Oct 2025', 'Nov 2025', 'Dec 2025', 'Jan 2026'];
                         if (value.toInt() >= 0 && value.toInt() < titles.length) {
                           return Padding(
                             padding: const EdgeInsets.only(top: 8.0),
                             child: Text(titles[value.toInt()], style: const TextStyle(color: Colors.grey, fontSize: 9)),
                           );
                         }
                         return const SizedBox();
                      },
                      reservedSize: 30,
                    ),
                  ),
                ),
                borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[200]!)),
                minY: 0,
                maxY: 100000,
                lineBarsData: [
                  // Income (Green)
                  LineChartBarData(
                    spots: const [
                       FlSpot(0, 0), FlSpot(1, 0), FlSpot(2, 0), FlSpot(3, 0), FlSpot(4, 0),
                       FlSpot(5, 15000), FlSpot(6, 0), FlSpot(7, 0),
                    ],
                    isCurved: true,
                    color: Colors.teal,
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: false),
                  ),
                  // Expenses (Dark Blue)
                  LineChartBarData(
                    spots: const [
                       FlSpot(0, 48000), FlSpot(1, 46000), FlSpot(2, 94000), FlSpot(3, 70000), FlSpot(4, 80000),
                       FlSpot(5, 30000), FlSpot(6, 0), FlSpot(7, 0),
                    ],
                    isCurved: true,
                    color: const Color(0xFF1E2B58),
                    barWidth: 3,
                    dotData: const FlDotData(show: true),
                    belowBarData: BarAreaData(show: false),
                  ),
                ],
              ),
            ),
           ),
        ],
      ),
    );
  }

  Widget _buildLegendWithCircle(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(text, style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 12)),
      ],
    );
  }
}
