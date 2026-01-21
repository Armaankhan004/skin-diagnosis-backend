import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:smartledger_ai_flutter/core/theme/app_colors.dart';
import 'package:smartledger_ai_flutter/core/theme/app_text_styles.dart';

class SmartIntegrationsScreen extends StatelessWidget {
  const SmartIntegrationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'SmartIntegrations',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        iconTheme: Theme.of(context).appBarTheme.iconTheme,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min, // Allow column to shrink to fit content
              children: [
                // Integration Logos Area (Visual Approximation)
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 24,
                  runSpacing: 24,
                  children: [
                    // Zoho Books Logo Placeholder
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                           Container(
                             padding: const EdgeInsets.all(4),
                             decoration: BoxDecoration(
                               border: Border.all(color: Colors.blue, width: 2),
                               borderRadius: BorderRadius.circular(4)
                             ),
                             child: const Icon(Icons.all_inclusive, color: Colors.blue, size: 24),
                           ),
                           const SizedBox(width: 8),
                           Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             mainAxisSize: MainAxisSize.min,
                             children: [
                               Text('Zoho', style: GoogleFonts.inter(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 16)),
                               Text('Books', style: GoogleFonts.inter(color: Theme.of(context).colorScheme.onSurface, fontSize: 16)),
                             ],
                           )
                        ],
                      ),
                    ),
                     // WhatsApp Logo Placeholder
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.chat_bubble, color: Colors.green, size: 32),
                         const SizedBox(width: 8),
                        Text('WhatsApp', style: GoogleFonts.inter(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 18)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 48),
                
                // Text Content
                Container(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Text(
                    'Effortlessly integrate your favorite accounting apps or make the switch to SmartLedger.AI. With 10+ powerful integrations, managing your finances has never been easier.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Get started today!',
                  style: GoogleFonts.inter(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 40),

                // New Integration Button
                ElevatedButton.icon(
                  onPressed: () => _showSelectionDialog(context),
                  icon: const Icon(Icons.add, color: Colors.white, size: 20),
                  label: Text(
                    'New Integration',
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close, color: Theme.of(context).iconTheme.color),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Text(
                'Select To Continue',
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Select a platform to continue the integration',
                style: GoogleFonts.inter(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 32),
              Column(
                children: [
                   _buildIntegrationOptionCard(
                      context,
                      'Zoho Books',
                       Icons.all_inclusive,
                      () {
                        Navigator.pop(context);
                        _showZohoProgressDialog(context);
                      },
                      isZoho: true,
                    ),
                  const SizedBox(height: 16),
                   _buildIntegrationOptionCard(
                      context,
                      'WhatsApp',
                      Icons.chat_bubble,
                      () {
                         Navigator.pop(context);
                        _showWhatsAppConnectDialog(context);
                      },
                      isWhatsApp: true,
                    ),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'If you have an ad blocker enabled, please disable it to ensure integrations work properly.',
                      style: GoogleFonts.inter(fontSize: 12, color: Theme.of(context).colorScheme.onSurface),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntegrationOptionCard(BuildContext context, String title, IconData icon, VoidCallback onTap, {bool isZoho = false, bool isWhatsApp = false}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 80, // Reduced height for vertical layout
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[200]!),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             if (isZoho) ...[
                Container(
                   padding: const EdgeInsets.all(4),
                   decoration: BoxDecoration(
                     border: Border.all(color: Colors.blue, width: 2),
                     borderRadius: BorderRadius.circular(4)
                   ),
                   child: const Icon(Icons.all_inclusive, color: Colors.blue, size: 24),
                 ),
                 const SizedBox(width: 8),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   mainAxisSize: MainAxisSize.min,
                   children: [
                     Text('Zoho', style: GoogleFonts.inter(color: AppColors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                     Text('Books', style: GoogleFonts.inter(color: AppColors.white, fontSize: 16)),
                   ],
                 )
             ] else if (isWhatsApp) ...[
                const Icon(Icons.chat_bubble, color: Colors.green, size: 32),
                 const SizedBox(width: 8),
                Text('WhatsApp', style: GoogleFonts.inter(color: AppColors.black, fontWeight: FontWeight.bold, fontSize: 18)),
             ],
          ],
        ),
      ),
    );
  }

  void _showZohoProgressDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close, color: Theme.of(context).iconTheme.color),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              Text(
                'Integration in Progress',
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Please do not close this window until the integration is complete.',
                style: GoogleFonts.inter(color: Colors.grey, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
               // Zoho Logo
               Container(
                 width: 140,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                       Container(
                         padding: const EdgeInsets.all(4),
                         decoration: BoxDecoration(
                           border: Border.all(color: Colors.blue, width: 2),
                           borderRadius: BorderRadius.circular(4)
                         ),
                         child: const Icon(Icons.all_inclusive, color: Colors.blue, size: 24),
                       ),
                       const SizedBox(width: 8),
                       Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         mainAxisSize: MainAxisSize.min,
                         children: [
                           Text('Zoho', style: GoogleFonts.inter(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight.bold, fontSize: 16)),
                           Text('Books', style: GoogleFonts.inter(color: Theme.of(context).colorScheme.onSurface, fontSize: 16)),
                         ],
                       )
                    ],
                  ),
               ),
               const SizedBox(height: 16),
               // Dashed Line (Vertical) - Approximate
               SizedBox(
                 height: 40,
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: List.generate(4, (index) => Container(width: 2, height: 6, color: Colors.grey[300])),
                 ),
               ),
               const SizedBox(height: 16),
              // SmartLedger Logo
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('img/Logo.png', height: 32),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showWhatsAppConnectDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Align(
                   alignment: Alignment.topRight,
                   child: IconButton(
                     icon: Icon(Icons.close, color: Theme.of(context).iconTheme.color),
                     onPressed: () => Navigator.pop(context),
                   ),
                 ),
                Center(
                  child: Text(
                    'Connect WhatsApp Integration',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                
                Text('Enter Name*', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Enter Name',
                    hintStyle: GoogleFonts.inter(color: Colors.grey),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: const BorderSide(color: Colors.grey)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14)
                  ),
                ),
                const SizedBox(height: 20),

                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 4,
                  children: [
                    Text('Enter Whatsapp Number*', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
                    const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        decoration: const BoxDecoration(
                          border: Border(right: BorderSide(color: Colors.grey)),
                        ),
                        child: Text('+91', style: GoogleFonts.inter(color: Theme.of(context).colorScheme.onSurface)),
                      ),
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: 'Enter Whatsapp Number',
                             hintStyle: GoogleFonts.inter(color: Colors.grey),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Checkbox(value: false, onChanged: (v) {}, activeColor: Theme.of(context).colorScheme.primary, checkColor: Theme.of(context).colorScheme.onPrimary),
                     Expanded(
                       child: Text(
                         'By connecting, you agree to communicate and receive WhatsApp messages from SmartLedger.Al related to your account and reports.',
                         style: GoogleFonts.inter(color: Colors.grey[700], fontSize: 13, height: 1.4),
                       ),
                     )
                  ],
                ),
                const SizedBox(height: 32),

                Center(
                  child: Column(
                    children: [
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          onPressed: null, // Disabled as per screenshot (grey)
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[300],
                            disabledBackgroundColor: Colors.grey[300],
                             disabledForegroundColor: Colors.grey[500],
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                          ),
                          child: Text(
                            'Request OTP',
                            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel', style: GoogleFonts.inter(color: Theme.of(context).colorScheme.error, fontSize: 14)),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
