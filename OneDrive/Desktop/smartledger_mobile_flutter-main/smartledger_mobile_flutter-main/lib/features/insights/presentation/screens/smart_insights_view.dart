import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SmartInsightsView extends StatefulWidget {
  const SmartInsightsView({super.key});

  @override
  State<SmartInsightsView> createState() => _SmartInsightsViewState();
}

class _SmartInsightsViewState extends State<SmartInsightsView> {
  String selectedAlertFilter = '5';
  String selectedActionFilter = '5';
  String selectedOpportunityFilter = '5';

  // What-if Scenario Modeling inputs
  String monthlyRevenueChange = '0%';
  String newHiresCount = '0 hires';
  String marketingSpendChange = '0%';
  String priceIncrease = '0%';

  // Results
  String cashRunway = '0 months';
  String profitMarginImpact = '+0%';
  String revenueImpact = '+0%';
  String cashRunwayImpact = '+0.00 months';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Determine if we are on a narrow screen (mobile/tablet portrait)
        final bool isMobile = constraints.maxWidth < 1200;

        return SelectionArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16), // Reduced padding for mobile
              child: Column(
                children: [
                  // Top Section: Alerts and What-if Scenario Modeling
                  isMobile
                      ? Column(
                          children: [
                            // Left Side (Alerts)
                            _buildAlertsSection(),
                            const SizedBox(height: 24),
                            // Right Side (Scenario)
                            _buildScenarioModelingCard(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 5,
                              child: _buildAlertsSection(),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 4,
                              child: _buildScenarioModelingCard(),
                            ),
                          ],
                        ),
                  const SizedBox(height: 32),
                  // Bottom Section: High Priority Actions and Growth Opportunities
                  isMobile
                      ? Column(
                          children: [
                            // High Priority Actions
                            _buildPriorityActionsSection(),
                            const SizedBox(height: 24),
                            // Growth Opportunities
                            _buildGrowthOpportunitiesSection(),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 1,
                              child: _buildPriorityActionsSection(),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 1,
                              child: _buildGrowthOpportunitiesSection(),
                            ),
                          ],
                        ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAlertsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, size: 20, color: const Color(0xFF1E2B58)),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'All Smart Insights',
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E2B58),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(4)),
              padding: const EdgeInsets.all(4),
              child: Icon(Icons.refresh, size: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildAlertCard(
          badgeText: 'COMPLIANCE ALERTS',
          description: '2 backdated invoices identified.',
          badgeBgColor: Colors.red.shade50,
          badgeTextColor: Colors.red,
          details: 'Backdated GST invoices raised: 2.',
          recommendation: 'Review backdated invoices.',
        ),
        const SizedBox(height: 16),
        _buildAlertCard(
          badgeText: 'OVERSPENDING ALERT',
          description: 'Overspending detected for Railway.',
          badgeBgColor: Colors.orange.shade50,
          badgeTextColor: Colors.orange,
          details: 'Railway Corporation (↑521.09%): ₹108.38 in Oct 2025 vs ₹17.45 in Sep 2025.',
          recommendation: 'Review Railway Corporation expenses.',
        ),
        const SizedBox(height: 16),
        _buildAlertCard(
          badgeText: 'UNAPPROVED EXPENSES',
          description: '4 unapproved expenses detected.',
          badgeBgColor: Colors.red.shade50,
          badgeTextColor: Colors.red,
          details: '4 unapproved uploaded expenses must be booked in accounts.',
          recommendation: 'Address unapproved expenses promptly.',
        ),
        const SizedBox(height: 16),
        _buildAlertCard(
          badgeText: 'INVOICES STATUS',
          description: 'Invoice status includes draft and approved.',
          badgeBgColor: Colors.blue.shade50,
          badgeTextColor: Colors.blue,
          details: '4 Draft invoices, 2 Approved invoices.',
          recommendation: 'Monitor invoice processing.',
        ),
        const SizedBox(height: 16),
        _buildAlertCard(
          badgeText: 'COMPLIANCE ALERTS',
          description: 'Compliance issues detected in invoices.',
          badgeBgColor: Colors.red.shade50,
          badgeTextColor: Colors.red,
          details: '6 invoices missing GSTIN.\n5 backdated GST invoices raised.',
          recommendation: 'Resolve compliance issues.',
        ),
        const SizedBox(height: 16),
        _buildFilterDropdown('Show', selectedAlertFilter, (value) {
          setState(() => selectedAlertFilter = value!);
        }),
      ],
    );
  }

  Widget _buildPriorityActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'High Priority Actions',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1E2B58),
          ),
        ),
        const SizedBox(height: 16),
        _buildActionCard(
          'Optimize Marketing ROI',
          'Review and reallocate marketing budget based on performance data',
          Colors.green,
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          'Improve Collections',
          'Implement stricter payment terms for overdue accounts',
          Colors.blue,
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          'Monitor Cash Flow',
          'Track cash burn rate and maintain adequate runway',
          Colors.orange,
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          'Enhance Customer Experience',
          'Conduct surveys to gather feedback and identify areas for improvement',
          Colors.green,
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          'Streamline Operations',
          'Adopt automation tools to reduce manual processes and increase efficiency',
          Colors.blue,
        ),
        const SizedBox(height: 16),
        _buildFilterDropdown('Show', selectedActionFilter, (value) {
          setState(() => selectedActionFilter = value!);
        }),
      ],
    );
  }

  Widget _buildGrowthOpportunitiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Growth Opportunities',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1E2B58),
          ),
        ),
        const SizedBox(height: 16),
        _buildOpportunityCard(
          'Expand Customer Base',
          'Leverage improved CAC efficiency for customer acquisition',
          Colors.orange,
        ),
        const SizedBox(height: 12),
        _buildOpportunityCard(
          'Optimize Pricing',
          'Consider price increases based on market positioning',
          Colors.green,
        ),
        const SizedBox(height: 12),
        _buildOpportunityCard(
          'Product Development',
          'Invest in new features based on customer feedback',
          Colors.blue,
        ),
        const SizedBox(height: 12),
        _buildOpportunityCard(
          'Strengthen Marketing Strategy',
          'Utilize data analytics for targeted campaigns and better reach',
          Colors.teal,
        ),
        const SizedBox(height: 12),
        _buildOpportunityCard(
          'Enhance Customer Support',
          'Implement a multi-channel support system for better user experience',
          Colors.orange,
        ),
        const SizedBox(height: 16),
        _buildFilterDropdown('Show', selectedOpportunityFilter, (value) {
          setState(() => selectedOpportunityFilter = value!);
        }),
      ],
    );
  }

  Widget _buildAlertCard({
    required String badgeText,
    required String description,
    required Color badgeBgColor,
    required Color badgeTextColor,
    required String details,
    required String recommendation,
  }) {
    return InkWell(
      onTap: () => _showInsightDialog(
        badgeText: badgeText,
        description: description,
        badgeBgColor: badgeBgColor,
        badgeTextColor: badgeTextColor,
        details: details,
        recommendation: recommendation,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
           border: Border(left: BorderSide(color: Color(0xFFE5E7EB), width: 1), top: BorderSide(color: Color(0xFFE5E7EB), width: 1), bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1), right: BorderSide(color: Color(0xFFE5E7EB), width: 1)),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(width: 4, color: badgeTextColor),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: badgeBgColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                badgeText,
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: badgeTextColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(Icons.circle, size: 6, color: Colors.black),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    description,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Row(
                        children: [
                          Icon(Icons.thumb_up_alt_outlined, size: 20, color: Colors.orange.shade300),
                           const SizedBox(width: 12),
                          Icon(Icons.thumb_down_alt_outlined, size: 20, color: Colors.orange.shade300),
                          const SizedBox(width: 12),
                          const Icon(Icons.arrow_forward_rounded, size: 20, color: Color(0xFF1E2B58)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showInsightDialog({
    required String badgeText,
    required String description,
    required Color badgeBgColor,
    required Color badgeTextColor,
    required String details,
    required String recommendation,
  }) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: Colors.white,
        child: Container(
          width: 500, // Fixed width suitable for web dialogs
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: badgeBgColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Text(
                      badgeText,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: badgeTextColor,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.thumb_up_alt_outlined, size: 20, color: Colors.orange.shade300),
                      const SizedBox(width: 16),
                      Icon(Icons.thumb_down_alt_outlined, size: 20, color: Colors.orange.shade300),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Description
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(Icons.circle, size: 6, color: Colors.black),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      description,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
               const SizedBox(height: 24),
               const Divider(),
               const SizedBox(height: 24),

              // Details
              Text(
                'Details:',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(Icons.circle, size: 6, color: Colors.black),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      details,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Recommendation
              Text(
                'Recommendation:',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 16),
               Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(Icons.circle, size: 6, color: Colors.black),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      recommendation,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 24),

              // Footer Actions
              Text(
                'Take Actions',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E2B58),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    ),
                    child: Text(
                      'View Invoices',
                      style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 12),
                   ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E2B58),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    ),
                    child: Text(
                      'View Vendors',
                      style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Icon(Icons.delete_outline, color: Colors.red.shade400, size: 24),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScenarioModelingCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What-if Scenario Modeling',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF1E2B58),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Model the potential financial impact of key business decisions. Adjust the inputs below to see how they might affect your financial health.',
            style: GoogleFonts.inter(
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 24),
          // Resonsive Inputs
          LayoutBuilder(builder: (context, constraints) {
             // If narrow, stack them. If wide, maybe 2 per row. 
             // For now, let's keep them stacked but ensure they don't overflow horizontally.
             return Column(
               children: [
                 _buildDropdownField(
                  'Monthly Revenue Change (%)',
                  monthlyRevenueChange,
                  ['0%', '5%', '10%', '15%', '20%'],
                  (value) => setState(() => monthlyRevenueChange = value!),
                ),
                const SizedBox(height: 16),
                _buildDropdownField(
                  'New Hires (at \$8k/month each)',
                  newHiresCount,
                  ['0 hires', '5 hires', '10 hires', '15 hires', '20 hires'],
                   (value) => setState(() => newHiresCount = value!),
                ),
                const SizedBox(height: 16),
                _buildDropdownField(
                  'Marketing Spend Change (%)',
                  marketingSpendChange,
                  ['0%', '5%', '10%', '15%', '20%'],
                   (value) => setState(() => marketingSpendChange = value!),
                ),
                const SizedBox(height: 16),
                 _buildDropdownField(
                  'Price Increase (%)',
                  priceIncrease,
                  ['0%', '5%', '10%', '15%', '20%'],
                   (value) => setState(() => priceIncrease = value!),
                ),
               ],
             );
          }),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Calculate impact logic mocked
                setState(() {
                  cashRunway = '8 months';
                  profitMarginImpact = '+12%';
                  revenueImpact = '+5%';
                  cashRunwayImpact = '+2.5 months';
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E2B58),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                'Calculate Impact',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                      _buildResultItem('Cash Runway (New)', cashRunway, Colors.black),
                      _buildResultItem('Profit Margin Impact', profitMarginImpact, Colors.black),
                   ],
                ),
                SizedBox(height: 24),
                Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                      _buildResultItem('Revenue Impact', revenueImpact, Colors.black),
                      _buildResultItem('Cash Runway Impact', cashRunwayImpact, Colors.black),
                   ],
                ),
              ]
            )
          )
        ],
      ),
    );
  }

  Widget _buildResultItem(String label, String value, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center, // Centered in image
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(
    String label,
    String currentValue,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
           children: [
             Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.info_outline, size: 14, color: Colors.indigo.shade900),
           ]
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: currentValue,
              isExpanded: true,
              icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey.shade600),
              items: items.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
               // Add MenuMaxHeight if needed for long lists, but these are short
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard(String title, String description, Color accentColor) {
    return Container(
       width: double.infinity,
       padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
           BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
           border: Border(left: BorderSide(color: accentColor, width: 3)),
        ),
        padding: const EdgeInsets.only(left: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpportunityCard(
    String title,
    String description,
    Color accentColor,
  ) {
    return _buildActionCard(title, description, accentColor);
  }

  Widget _buildFilterDropdown(
    String label,
    String? value,
    Function(String?) onChanged,
  ) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(4),
             color: Colors.white,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value ?? '5',
              style: GoogleFonts.inter(fontSize: 13, color: Colors.black),
              icon: Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey.shade600),
              items: ['1', '3', '5', '10']
                  .map((val) => DropdownMenuItem(
                        value: val,
                        child: Text(val),
                      ))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'of 5 Results',
          style: GoogleFonts.inter(
            fontSize: 13,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
