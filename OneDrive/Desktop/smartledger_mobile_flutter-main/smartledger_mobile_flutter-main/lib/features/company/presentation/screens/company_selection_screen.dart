import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smartledger_ai_flutter/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:smartledger_ai_flutter/features/company/presentation/screens/add_company_screen.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/screens/login_screen.dart';

class CompanySelectionScreen extends StatefulWidget {
  const CompanySelectionScreen({super.key});

  @override
  State<CompanySelectionScreen> createState() => _CompanySelectionScreenState();
}

class _CompanySelectionScreenState extends State<CompanySelectionScreen> {
  bool _showSuccessBanner = true;
  
  final List<Map<String, dynamic>> _companies = [
    {
      'name': 'Blute',
      'gst': '29AAICB5319G1ZL',
      'icon': Icons.hexagon_outlined,
      'iconColor': Colors.blue,
    },
    {
      'name': 'Kompany test',
      'gst': '29AAMCP9248E1Z7',
      'icon': Icons.text_fields,
      'iconColor': Colors.grey,
    },
  ];

  @override
  void initState() {
    super.initState();
    // Hide success banner after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showSuccessBanner = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color darkBlue = Color(0xFF1E2B58);

    return Scaffold(
      backgroundColor: Colors.white, // Match image bg
      appBar: AppBar(
        title: Image.asset(
          'img/Logo.png',
          height: 32,
          fit: BoxFit.contain,
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: darkBlue),
          onPressed: () {
            // Check if we can pop, otherwise go to Login
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
               // If it was pushed via replacement or is root, go to Login explicitly
               // This handles the "Sign Out" behavior effectively if they go back from here
               // But usually "Back" just pops.
               // Let's ensure we can go back.
               // Since OTP screen used pushReplacement, we can't just pop to OTP.
               // We should probably route to LoginScreen logic or just let the user "Exit" if they are at root.
               // But user asked for "option of going back".
               // I will make it go to LoginScreen if pop fails.
               Navigator.of(context).pushReplacement(
                 MaterialPageRoute(builder: (context) => const LoginScreen()),
               );
            }
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Success Banner
            if (_showSuccessBanner)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Signed In successfully.',
                      style: GoogleFonts.inter(
                        color: Colors.green[700],
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!_showSuccessBanner) const SizedBox(height: 24), // Add spacing if banner gone
                    
                    Text(
                      'Select Company',
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: darkBlue,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Company Card
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ..._companies.asMap().entries.map((entry) {
                            final index = entry.key;
                            final company = entry.value;
                            return Column(
                              children: [
                                _buildCompanyTile(
                                  context,
                                  name: company['name']!,
                                  gst: 'GST: ${company['gst']}',
                                  icon: company['icon'] as IconData? ?? Icons.business,
                                  iconColor: company['iconColor'] as Color? ?? Colors.blue,
                                ),
                                const Divider(height: 1, indent: 70, endIndent: 20),
                              ],
                            );
                          }),

                          InkWell(
                             onTap: () async {
                               final result = await Navigator.of(context).push(
                                 MaterialPageRoute(builder: (context) => const AddCompanyScreen()),
                               );
                               
                               if (result != null && result is Map<String, dynamic>) {
                                 setState(() {
                                   _companies.add({
                                      'name': result['name'],
                                      'gst': result['gst'],
                                      'icon': Icons.business,
                                      'iconColor': Colors.indigo,
                                   });
                                 });
                               }
                             },
                             child: Padding(
                               padding: const EdgeInsets.symmetric(vertical: 16),
                               child: Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [
                                   Text(
                                     '+ Add Company',
                                     style: GoogleFonts.inter(
                                       color: darkBlue,
                                       fontWeight: FontWeight.w600,
                                       fontSize: 14,
                                     ),
                                   ),
                                 ],
                               ),
                             ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyTile(BuildContext context, {required String name, required String gst, required IconData icon, required Color iconColor}) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: const Color(0xFF1E2B58),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    gst,
                    style: GoogleFonts.inter(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
