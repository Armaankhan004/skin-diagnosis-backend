
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class LiquidityTab extends StatelessWidget {
  const LiquidityTab({super.key});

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
                _buildAccountsPayableAgingCard(),
                const SizedBox(height: 24),
                _buildAccountsReceivableAgingCard(),
                const SizedBox(height: 40),
              ],
            ),
          );
        }
      },
    );
  }

  Widget _buildTopSection(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildMetricCard(title: 'Working Capital', value: '₹ 227.39', subtitle: 'Cash available for operations', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Current Ratio', value: '2.52', subtitle: 'Healthy short-term position', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Quick Ratio', value: '2.52', subtitle: 'Immediate liquidity', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Cash Flow Ratio', value: '2.52', subtitle: 'Operating cash vs liabilities', infoIcon: true)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildMetricCard(title: 'Days Sales Outstanding', value: '24.33 Days', subtitle: 'Average collection period', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Days Payable Outstanding', value: '0 Days', subtitle: 'Average payment period', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Cash Conversion Cycle', value: '24.33 Days', subtitle: 'Days to convert to cash', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Cash Realization Rate', value: '2.4%', subtitle: 'Revenue realized as actual cash', infoIcon: true)),
          ],
        ),
      ],
    );
  }

  Widget _buildMobileTopSection(BuildContext context) {
    return Column(
      children: [
         _buildMetricCard(title: 'Working Capital', value: '₹ 227.39', subtitle: 'Cash available for operations', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Current Ratio', value: '2.52', subtitle: 'Healthy short-term position', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Quick Ratio', value: '2.52', subtitle: 'Immediate liquidity', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Cash Flow Ratio', value: '2.52', subtitle: 'Operating cash vs liabilities', infoIcon: true),
        const SizedBox(height: 16),
        _buildMetricCard(title: 'Days Sales Outstanding', value: '24.33 Days', subtitle: 'Average collection period', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Days Payable Outstanding', value: '0 Days', subtitle: 'Average payment period', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Cash Conversion Cycle', value: '24.33 Days', subtitle: 'Days to convert to cash', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Cash Realization Rate', value: '2.4%', subtitle: 'Revenue realized as actual cash', infoIcon: true),
      ],
    );
  }

  Widget _buildBottomSection(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _buildAccountsPayableAgingCard()),
          const SizedBox(width: 24),
          Expanded(child: _buildAccountsReceivableAgingCard()),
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

  Widget _buildAccountsPayableAgingCard() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Accounts Payable Aging', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.5,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(getTooltipColor: (_) => Colors.blueGrey),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        const style = TextStyle(color: Colors.grey, fontWeight: FontWeight.normal, fontSize: 10);
                        String text;
                        switch (value.toInt()) {
                          case 0: text = '0-30 Days'; break;
                          case 1: text = '31-60 Days'; break;
                          case 2: text = '61-90 Days'; break;
                          case 3: text = '90+ Days'; break;
                          default: return const SizedBox();
                        }
                        return SideTitleWidget(meta: meta, child: Text(text, style: style));
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Text('₹ ${value.toStringAsFixed(2)}', style: const TextStyle(color: Colors.grey, fontSize: 10));
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  horizontalInterval: 1.0, 
                  getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                  getDrawingVerticalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[200]!)),
                barGroups: [
                   BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 0.01, color: Colors.blue, width: 20, borderRadius: BorderRadius.circular(0))]),
                   BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 0.01, color: Colors.teal, width: 20, borderRadius: BorderRadius.circular(0))]),
                   BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 0.01, color: Colors.orange, width: 20, borderRadius: BorderRadius.circular(0))]),
                   BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 0.01, color: Colors.red, width: 20, borderRadius: BorderRadius.circular(0))]),
                ],
                maxY: 6.0, 
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountsReceivableAgingCard() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Accounts Receivable Aging', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.5,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                 barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(getTooltipColor: (_) => Colors.blueGrey),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        const style = TextStyle(color: Colors.grey, fontWeight: FontWeight.normal, fontSize: 10);
                        String text;
                        switch (value.toInt()) {
                          case 0: text = '0-30 Days'; break;
                          case 1: text = '31-60 Days'; break;
                          case 2: text = '61-90 Days'; break;
                          case 3: text = '90+ Days'; break;
                          default: return const SizedBox();
                        }
                        return SideTitleWidget(meta: meta, child: Text(text, style: style));
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                       reservedSize: 50,
                      interval: 200,
                      getTitlesWidget: (value, meta) {
                        final formatter = NumberFormat.compactCurrency(locale: 'en_IN', symbol: '₹');
                        return Text(formatter.format(value), style: const TextStyle(color: Colors.grey, fontSize: 9));
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                 gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                   horizontalInterval: 200,
                  getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                  getDrawingVerticalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[200]!)),
                barGroups: [
                   BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 0, color: const Color(0xFF1E2B58), width: 40, borderRadius: BorderRadius.circular(0))]),
                   BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 0, color: const Color(0xFF1E2B58), width: 40, borderRadius: BorderRadius.circular(0))]),
                   BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 0, color: const Color(0xFF1E2B58), width: 40, borderRadius: BorderRadius.circular(0))]),
                   BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 1050, color: const Color(0xFF1E2B58), width: 40, borderRadius: BorderRadius.circular(2))]), // High value for 90+ days
                ],
                maxY: 1200,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
