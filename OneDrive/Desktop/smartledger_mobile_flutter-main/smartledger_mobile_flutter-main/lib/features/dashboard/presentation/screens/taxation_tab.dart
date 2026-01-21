
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TaxationTab extends StatelessWidget {
  const TaxationTab({super.key});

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
                _buildTopMetrics(context),
                const SizedBox(height: 24),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _buildTaxLiabilityTrendCard()),
                      const SizedBox(width: 24),
                      Expanded(child: _buildTaxEfficiencyAnalysisCard()),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildTaxCalendarCard(),
                const SizedBox(height: 24),
                _buildTaxOptimisationCard(),
                const SizedBox(height: 40),
              ],
            ),
          );
        } else {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                 _buildMobileMetrics(context),
                const SizedBox(height: 24),
                _buildTaxLiabilityTrendCard(),
                const SizedBox(height: 24),
                _buildTaxEfficiencyAnalysisCard(),
                const SizedBox(height: 24),
                _buildTaxCalendarCard(),
                const SizedBox(height: 24),
                _buildTaxOptimisationCard(),
                const SizedBox(height: 40),
              ],
            ),
          );
        }
      },
    );
  }

  Widget _buildTopMetrics(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildMetricCard(title: 'Total Tax Liability', value: '₹ 150.00', subtitle: 'Current FY total', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Tax Paid (YTD)', value: '₹ 0.00', subtitle: 'Advance tax paid', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Tax Due', value: '₹ 150.00', subtitle: 'Remaining liability', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Tax Credits', value: 'N/A', subtitle: 'Available credits', infoIcon: true)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildMetricCard(title: 'GST Payable', value: '₹ 150.00', subtitle: 'Due next month', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'GST Receivable', value: '₹ 0.00', subtitle: 'Input tax credit', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'Net GST', value: 'N/A', subtitle: 'Net payable', infoIcon: true)),
            const SizedBox(width: 16),
            Expanded(child: _buildMetricCard(title: 'GST Compliance Score', value: 'N/A', subtitle: 'Filing compliance', infoIcon: true)),
          ],
        ),
      ],
    );
  }

  Widget _buildMobileMetrics(BuildContext context) {
    return Column(
      children: [
         _buildMetricCard(title: 'Total Tax Liability', value: '₹ 150.00', subtitle: 'Current FY total', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Tax Paid (YTD)', value: '₹ 0.00', subtitle: 'Advance tax paid', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Tax Due', value: '₹ 150.00', subtitle: 'Remaining liability', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Tax Credits', value: 'N/A', subtitle: 'Available credits', infoIcon: true),
        const SizedBox(height: 16),
        _buildMetricCard(title: 'GST Payable', value: '₹ 150.00', subtitle: 'Due next month', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'GST Receivable', value: '₹ 0.00', subtitle: 'Input tax credit', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'Net GST', value: 'N/A', subtitle: 'Net payable', infoIcon: true),
        const SizedBox(height: 16),
         _buildMetricCard(title: 'GST Compliance Score', value: 'N/A', subtitle: 'Filing compliance', infoIcon: true),
      ],
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String subtitle,
    Color subtitleColor = Colors.grey,
    bool infoIcon = false,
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
              Flexible(child: Text(title, style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 11, fontWeight: FontWeight.w500))),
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

  Widget _buildComingSoonBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange),
      ),
      child: Text('Coming Soon', style: GoogleFonts.inter(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildTaxLiabilityTrendCard({double? height}) {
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
              Text('Tax Liability Trend', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
              _buildComingSoonBadge(),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 8,
            children: [
              _buildLegendItem(const Color(0xFFFF4D4D), 'Tax Liability (₹k)'), // Reddish
              _buildLegendItem(const Color(0xFF1E2B58), 'Effective Tax Rate (%)'),
            ],
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.6,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  horizontalInterval: 0.5,
                   getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                   getDrawingVerticalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                ),
                titlesData: FlTitlesData(
                  rightTitles: AxisTitles(
                    axisNameWidget: Text('Effective Tax Rate (%)', style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                    axisNameSize: 20,
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      interval: 0.5,
                       getTitlesWidget: (value, meta) {
                        return Text('${(value * 100).toInt()}%', style: const TextStyle(color: Colors.grey, fontSize: 10));
                      },
                    )
                  ),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    axisNameWidget: Text('Tax Liability (₹k)', style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                    axisNameSize: 20,
                    sideTitles: SideTitles(
                      showTitles: true,
                       reservedSize: 40,
                      interval: 0.5,
                      getTitlesWidget: (value, meta) {
                        return Text(value.toStringAsFixed(1), style: const TextStyle(color: Colors.grey, fontSize: 10));
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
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
                 minY: -1,
                 maxY: 1,
                lineBarsData: [
                   LineChartBarData(
                    spots: const [FlSpot(0, 0)], // Single dot
                    isCurved: false,
                    color: Colors.red,
                    barWidth: 0,
                     dotData: FlDotData(show: true, getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(radius: 4, color: Colors.red)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaxEfficiencyAnalysisCard({double? height}) {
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
              Text('Tax Efficiency Analysis', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
              _buildComingSoonBadge(),
            ],
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.6,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    axisNameWidget: Text('Tax Rate', style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                    axisNameSize: 20,
                    sideTitles: SideTitles(
                      showTitles: true,
                       reservedSize: 30,
                       interval: 5,
                      getTitlesWidget: (value, meta) {
                         if (value % 5 == 0) {
                           return Text('${value.toInt()}%', style: const TextStyle(color: Colors.grey, fontSize: 10));
                         }
                         return const SizedBox();
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                         const titles = ['Your ETR', 'Industry Avg', 'Statutory Rate'];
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
                 gridData: FlGridData(
                  show: true,
                  horizontalInterval: 5,
                   getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                   getDrawingVerticalLine: (value) => FlLine(color: Colors.grey[200]!, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[200]!)),
                maxY: 35,
                barGroups: [], // Empty
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaxCalendarCard() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Text('Tax Calendar & Compliance', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
              _buildComingSoonBadge(),
            ],
          ),
          const SizedBox(height: 16),
          // Header Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              width: 600, // Minimum width for the table
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              color: Colors.grey[50],
              child: Row(
                children: [
                  Expanded(child: Text('TAX TYPE', style: GoogleFonts.inter(color: const Color(0xFF1E2B58), fontSize: 12, fontWeight: FontWeight.bold))),
                  Expanded(child: Text('DUE DATE', style: GoogleFonts.inter(color: const Color(0xFF1E2B58), fontSize: 12, fontWeight: FontWeight.bold))),
                  Expanded(child: Text('AMOUNT', style: GoogleFonts.inter(color: const Color(0xFF1E2B58), fontSize: 12, fontWeight: FontWeight.bold))),
                  Expanded(child: Text('STATUS', style: GoogleFonts.inter(color: const Color(0xFF1E2B58), fontSize: 12, fontWeight: FontWeight.bold))),
                  Expanded(child: Text('ACTIONS', style: GoogleFonts.inter(color: const Color(0xFF1E2B58), fontSize: 12, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          ),
           const SizedBox(height: 40),
           Center(child: Text('No data available', style: GoogleFonts.inter(color: Colors.grey[600]))),
           const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildTaxOptimisationCard() {
    return _buildCardContainer(
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tax Optimisation Opportunities', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF1E2B58))),
          const SizedBox(height: 24),
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              SizedBox(
                width: 300, // Constrain width so it wraps nicely on mobile but side-by-side on desktop if space allows
                child: Column(
                  children: [
                    Wrap(
                       crossAxisAlignment: WrapCrossAlignment.center,
                       spacing: 8,
                       runSpacing: 4,
                       alignment: WrapAlignment.center,
                      children: [
                        Text('Available Deductions', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF1E2B58))),
                        _buildComingSoonBadge(),
                      ],
                    ),
                    const SizedBox(height: 40),
                    Center(child: Text('No data available', style: GoogleFonts.inter(color: Colors.grey[600]))),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
              SizedBox(
                width: 300,
                child: Column(
                  children: [
                    Wrap(
                       crossAxisAlignment: WrapCrossAlignment.center,
                       spacing: 8,
                       runSpacing: 4,
                       alignment: WrapAlignment.center,
                      children: [
                        Text('Tax Planning Strategies', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: const Color(0xFF1E2B58))),
                         _buildComingSoonBadge(),
                      ],
                    ),
                     const SizedBox(height: 40),
                    Center(child: Text('No data available', style: GoogleFonts.inter(color: Colors.grey[600]))),
                     const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ],
       )
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 20, height: 12, color: color), 
        const SizedBox(width: 8),
        Text(text, style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 12)),
      ],
    );
  }
}
