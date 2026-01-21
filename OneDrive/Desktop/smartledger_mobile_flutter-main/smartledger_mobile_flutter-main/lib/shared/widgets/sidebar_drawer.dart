import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_event.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/screens/login_screen.dart';
import 'package:smartledger_ai_flutter/features/integrations/presentation/screens/smart_integrations_screen.dart';
import 'package:smartledger_ai_flutter/features/smart_uploads/presentation/screens/smart_uploads_screen.dart';
import 'package:smartledger_ai_flutter/core/theme/app_colors.dart';
import 'package:smartledger_ai_flutter/core/theme/app_text_styles.dart';

class SidebarDrawer extends StatelessWidget {
  const SidebarDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // Colors based on Screenshot 2 (Dark Blue Theme)
    const Color backgroundColor = AppColors.darkBlue;
    const Color activeColor = AppColors.orange;
    const Color textColor = AppColors.white;
    // const Color sectionHeaderColor = Color(0xFF8fa1cc); // Lighter blue-grey for headers
    final Color sectionHeaderColor = AppColors.white.withOpacity(0.6);

    return Drawer(
      child: Container(
        color: backgroundColor,
        child: Column(
          children: [
            // 1. Logo Section
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Image.asset(
                  'img/logo-dashboard.png',
                  height: 40, // Adjusted height for logo
                  alignment: Alignment.centerLeft,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const Divider(color: Colors.white24, height: 1),
            
            // 2. Scrollable Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                children: [
                  // Dashboard (Active)
                  _buildMenuItem(
                    icon: Icons.dashboard,
                    label: 'Dashboard',
                    isActive: true,
                    activeColor: activeColor,
                    textColor: textColor,
                    onTap: () {
                      Navigator.pop(context); // Close drawer
                    },
                  ),
                  const SizedBox(height: 4),
                  // SmartAuditor
                  _buildMenuItem(
                    icon: Icons.auto_awesome,
                    label: 'SmartAuditor',
                    textColor: textColor,
                    onTap: () {},
                  ),

                  const SizedBox(height: 24),
                  _buildSectionHeader('SALES', sectionHeaderColor),
                  _buildMenuItem(icon: Icons.receipt_long, label: 'Sales Invoices', textColor: textColor, hasAddIcon: true),
                  _buildMenuItem(icon: Icons.business_center, label: 'Clients', textColor: textColor, hasAddIcon: true),
                  _buildMenuItem(icon: Icons.description, label: 'Quotes', textColor: textColor, hasAddIcon: true),
                  _buildMenuItem(icon: Icons.folder_open, label: 'Projects', textColor: textColor, hasAddIcon: true),
                  _buildMenuItem(icon: Icons.inventory_2, label: 'Inventory', textColor: textColor, hasAddIcon: true),

                  const SizedBox(height: 24),
                  _buildSectionHeader('PURCHASES', sectionHeaderColor),
                  _buildMenuItem(icon: Icons.receipt, label: 'Purchase Invoices', textColor: textColor, hasAddIcon: true),
                  _buildMenuItem(icon: Icons.people_alt, label: 'Vendors', textColor: textColor, hasAddIcon: true),
                  _buildMenuItem(icon: Icons.category, label: 'Categories', textColor: textColor, hasAddIcon: true),

                  const SizedBox(height: 24),
                  _buildSectionHeader('BULK UPLOADS', sectionHeaderColor),
                  _buildMenuItem(
                    icon: Icons.upload_file, 
                    label: 'SmartUploads', 
                    textColor: textColor, 
                    hasAddIcon: true,
                    onTap: () {
                      Navigator.pop(context); // Close drawer
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SmartUploadsScreen()),
                      );
                    },
                  ),

                  const SizedBox(height: 24),
                  _buildSectionHeader('REPORTS/SHEETS', sectionHeaderColor),
                  _buildMenuItem(icon: Icons.analytics, label: 'Reports', textColor: textColor),
                  _buildMenuItem(icon: Icons.inbox, label: 'Assets', textColor: textColor, hasAddIcon: true),

                  const SizedBox(height: 24),
                  _buildSectionHeader('INTEGRATIONS', sectionHeaderColor),
                  _buildMenuItem(
                    icon: Icons.cable,
                    label: 'SmartIntegrations',
                    textColor: textColor,
                    onTap: () {
                      Navigator.pop(context); // Close drawer
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SmartIntegrationsScreen()),
                      );
                    },
                  ),

                  const SizedBox(height: 24),
                  _buildSectionHeader('ACCOUNTS/ MANAGE', sectionHeaderColor),
                  _buildMenuItem(icon: Icons.account_tree, label: 'Chart Of Accounts', textColor: textColor),
                  _buildMenuItem(icon: Icons.book, label: 'Journals', textColor: textColor),
                  _buildMenuItem(icon: Icons.exposure, label: 'Opening Balances', textColor: textColor),
                  // Features from Screenshot 1 (Settings)
                  _buildMenuItem(icon: Icons.settings, label: 'Settings', textColor: textColor),
                ],
              ),
            ),

            // 3. Bottom Section (User & Company)
            Container(
              padding: const EdgeInsets.all(16),
              color: const Color(0xFF152042), // Slightly darker blue for bottom area - keeping for contrast or replace with black?
              // Let's use black or a darken method on darkBlue to stay in system, but for now specific hex is fine if it matches design intent.
              // Actually, let's use AppColors.black for premium contrast if it looks good, or keep hardcoded for visual hierarchy if not provided in palette.
              // Prompt says "uniform style guide". The image doesn't have 152042. It has 19275F.
              // I will use AppColors.darkBlue.withOpacity(0.8) or similar, but 152042 is distinct. 
              // I'll stick to AppColors.darkBlue but maybe use a container with a divider.
              // Revert to hardcoded for now to avoid breaking visual hierarchy if I don't see it, OR assume 19275F is the ONLY blue.
              // I will use AppColors.black for the bottom section to match the "Typography Colors" section in the image which includes Black.
              // It gives a nice footer look.
              // color: AppColors.black,
              child: Column(
                children: [
                  // User Profile
                  // User Profile
                  Builder(
                    builder: (context) {
                      return InkWell(
                        onTap: () {
                          // Calculate position for the popup
                          final RenderBox button = context.findRenderObject() as RenderBox;
                          final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
                          final RelativeRect position = RelativeRect.fromRect(
                            Rect.fromPoints(
                              button.localToGlobal(Offset.zero, ancestor: overlay),
                              button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay),
                            ),
                            Offset.zero & overlay.size,
                          );

                          showMenu(
                            context: context,
                            position: RelativeRect.fromLTRB(
                              position.left + button.size.width, // Open to the right of the sidebar
                              position.top - 200, // Adjust vertical position to show above/near the button
                              position.left + button.size.width + 300, // Width of popup
                              position.bottom,
                            ),
                            elevation: 8,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            color: AppColors.white,
                            items: <PopupMenuEntry<dynamic>>[
                              // User Header
                              PopupMenuItem(
                                enabled: false, // Non-interactive header
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  child: Row(
                                    children: [
                                      const CircleAvatar(
                                        radius: 24,
                                        backgroundColor: Color(0xFFF5F5F5), // Light grey bg
                                        child: Text(
                                          'R',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.darkBlue,
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'rayyan khan',
                                            style: AppTextStyles.bodyLarge.copyWith(
                                              color: AppColors.darkBlue,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            'rayyan@progton.com',
                                            style: GoogleFonts.inter(
                                              color: AppColors.darkBlue,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const PopupMenuDivider(),
                              // Account Settings
                              PopupMenuItem(
                                value: 'settings',
                                onTap: () {},
                                child: Row(
                                  children: [
                                    const Icon(Icons.settings_outlined, color: AppColors.darkBlue, size: 20),
                                    const SizedBox(width: 12),
                                    Text('Account Settings', style: GoogleFonts.inter(color: AppColors.darkBlue, fontSize: 14)),
                                  ],
                                ),
                              ),
                              // Archives
                              PopupMenuItem(
                                value: 'archives',
                                onTap: () {},
                                child: Row(
                                  children: [
                                    const Icon(Icons.archive_outlined, color: AppColors.darkBlue, size: 20),
                                    const SizedBox(width: 12),
                                    Text('Archives/ Deleted Items', style: GoogleFonts.inter(color: AppColors.darkBlue, fontSize: 14)),
                                  ],
                                ),
                              ),
                              const PopupMenuDivider(),
                              // Logout
                              PopupMenuItem(
                                value: 'logout',
                                onTap: () async {
                                  // Use Bloc to sign out
                                  context.read<AuthBloc>().add(SignOutEvent());
                                  
                                  if (context.mounted) {
                                    Navigator.of(context).pushAndRemoveUntil(
                                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                                      (route) => false,
                                    );
                                  }
                                },
                                child: Row(
                                  children: [
                                    const Icon(Icons.logout, color: AppColors.red, size: 20),
                                    const SizedBox(width: 12),
                                    Text('Logout', style: GoogleFonts.inter(color: AppColors.red, fontSize: 14, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                        child: Row(
                          children: [
                            const CircleAvatar(
                              radius: 18,
                              backgroundColor: AppColors.white,
                              child: Text('R', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.darkBlue)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'rayyan khan',
                                style: GoogleFonts.inter(color: AppColors.white, fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: Colors.white54),
                          ],
                        ),
                      );
                    }
                  ),
                  const SizedBox(height: 16),
                  
                  // Company Card
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey, // Very light blue/white
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                           decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey[300]!)
                          ),
                          child: const Icon(Icons.business, color: AppColors.darkBlue, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Blute',
                                style: GoogleFonts.inter(
                                  color: AppColors.darkBlue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                'GST: 29AAICB5319...',
                                style: GoogleFonts.inter(
                                  color: AppColors.darkBlue,
                                  fontSize: 10,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.swap_vert, color: AppColors.darkBlue),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8),
      child: Text(
        title,
        style: GoogleFonts.inter(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    required Color textColor,
    bool isActive = false,
    Color activeColor = Colors.transparent,
    bool hasAddIcon = false,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: isActive ? activeColor : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap ?? () {},
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Icon(icon, color: textColor, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: GoogleFonts.inter(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
                if (hasAddIcon)
                  const Icon(Icons.add, color: Colors.white54, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
