import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smartledger_ai_flutter/core/theme/app_colors.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/screens/login_screen.dart'; // Temporary for logout
import 'package:smartledger_ai_flutter/features/smart_uploads/presentation/screens/smart_uploads_screen.dart';
import 'package:provider/provider.dart';
import 'package:smartledger_ai_flutter/features/smart_auditor/data/datasources/smart_auditor_data_source.dart';
import 'package:smartledger_ai_flutter/features/smart_auditor/presentation/providers/smart_auditor_provider.dart';
import 'package:smartledger_ai_flutter/features/smart_auditor/presentation/screens/ai_auditor_screen.dart';
// import 'package:smartledger_ai_flutter/features/reports/presentation/screens/reports_screen.dart'; // Placeholder

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SmartAuditorProvider(
        dataSource: SmartAuditorMockDataSource(),
      ),
      child: Scaffold(
        backgroundColor: Colors.white, // Light background as per new design
        body: SafeArea(
          child: _buildBody(),
        ),
        bottomNavigationBar: _buildBottomNavigationBar(),
        floatingActionButton: _buildFloatingActionButton(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return const AiAuditorScreen();
      case 2:
        return const Center(child: Text("Upload Screen")); // Handled by FAB, this is just placeholder
      case 3:
        return const Center(child: Text("Reports Screen"));
      case 4:
        return const Center(child: Text("Settings Screen"));
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header
          Row(
            children: [
              const Icon(Icons.business, color: AppColors.darkBlue, size: 28),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  children: [
                     Text(
                      '{Company Name}',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkBlue,
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.notifications_none, color: AppColors.darkBlue),
                onPressed: () {},
              ),
              GestureDetector(
                onTap: () {
                   // Navigate to profile
                },
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.grey[200],
                  child: const Icon(Icons.person, color: AppColors.darkBlue, size: 20),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          // 2. Main Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.1, // Adjust for card shape
            children: [
              _buildMenuCard(
                icon: Icons.receipt_long,
                title: 'Expenses',
                subtitle: 'Monitor your expenses',
                color: AppColors.darkBlue,
                onTap: () {},
              ),
              _buildMenuCard(
                icon: Icons.calculate,
                title: 'Invoices',
                subtitle: 'Raise & Approve invoices',
                color: AppColors.darkBlue,
                onTap: () {},
              ),
              _buildMenuCard(
                icon: Icons.psychology, // AI Brain icon approximation
                title: 'AI Auditor',
                subtitle: 'Get AI powered Insights',
                color: AppColors.darkBlue,
                onTap: () {
                   setState(() => _selectedIndex = 1);
                },
              ),
              _buildMenuCard(
                icon: Icons.upload_file,
                title: 'Upload Bills',
                subtitle: 'Analyze your P&L',
                color: AppColors.darkBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SmartUploadsScreen()),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 30),

          // 3. AI Insights Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Insights',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkGrey,
                  ),
                ),
                const SizedBox(height: 16),
                
                _buildInsightItem(
                  title: 'New Vendors:',
                  content: '10 new Vendors added this month compared to last month. Consider reviewing Vendors to avoid expenses.',
                ),
                _buildInsightItem(
                  title: 'Clients:',
                  content: '5 new Clients added. Raise invoices without fail',
                ),
                _buildInsightItem(
                  title: 'New Vendors:',
                  content: '10 new Vendors added this month compared to last month. Consider reviewing Vendors to avoid expenses.',
                ),
                _buildInsightItem(
                  title: 'Clients:',
                  content: '5 new Clients added. Raise invoices without fail',
                ),
              ],
            ),
          ),
          // Extra space for FAB
          const SizedBox(height: 80), 
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(10), // Reduced size slightly
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.white, width: 2), // White outline icon
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.white70,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightItem({required String title, required String content}) {
    // Basic bolding logic for "Vendors" and "Clients" as seen in image
    // For specific bolding, RichText is needed, simplified here.
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  bool _isNavHidden = false;

  Widget _buildBottomNavigationBar() {
    // We need to animate the height of the BottomNavigationBar so the Scaffold body expands.
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      height: _isNavHidden ? 30 : 100, // Shrink to just fit the arrow tab when hidden
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // 1. The White Bar Background (Slides Down)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            bottom: _isNavHidden ? -80 : 0, // Slide off screen
            left: 0,
            right: 0,
            height: 80, 
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    offset: const Offset(0, -2),
                    blurRadius: 10,
                  ),
                ],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)), // Subtle rounding if needed
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0.0), // Spacing handled by row
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center, // Align items vertically center
                  children: [
                    _buildNavItem(icon: Icons.home_outlined, selectedIcon: Icons.home_filled, label: 'Home', index: 0),
                    _buildNavItem(icon: Icons.auto_awesome_outlined, selectedIcon: Icons.auto_awesome, label: 'AI Auditor', index: 1),
                    
                    const SizedBox(width: 70), // Gap for Upload Button
                    
                    _buildNavItem(icon: Icons.bar_chart_outlined, selectedIcon: Icons.bar_chart, label: 'Reports', index: 3),
                    _buildNavItem(icon: Icons.settings_outlined, selectedIcon: Icons.settings, label: 'Settings', index: 4),
                  ],
                ),
              ),
            ),
          ),

          // 2. The Upload Button (Slides Down)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            bottom: _isNavHidden ? -80 : 35, // Slide off screen with bar
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 65, height: 65,
                  decoration: BoxDecoration(
                    color: AppColors.darkBlue,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.darkBlue.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  ),
                  child: Center(
                    child: const Icon(Icons.camera_alt_outlined, color: Colors.white, size: 28),
                  ),
                ),
                const SizedBox(height: 4),
                 Text(
                  "Upload",
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: AppColors.textSecondary, // Match other labels grey/dark
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          // 3. The Bottom Arrow / Drawer Handle (Stays or moves slightly?)
          // Image 2 shows it exactly at the bottom.
          // Image 1 shows it exactly at the bottom (overlapping bar).
          // So it stays fixed at bottom: 0.
          Positioned(
            bottom: 0, 
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isNavHidden = !_isNavHidden;
                });
              },
              child: Container( // No need for specific animation on container itself if it doesn't move
                margin: const EdgeInsets.only(bottom: 0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     // The small grey pill might move with the bar? 
                     // In image 2 (hidden), only the blue tab is visible?
                     // Reference image seems to show ONLY blue tab in right image.
                     // The grey pill is part of the white bar usually?
                     // Let's assume grey pill should slide down with bar.
                     // Move grey pill to inside the white bar or animate it out.
                     // Let's attach grey pill to this column but animate specific visibility?
                     // Actually, usually that pill is a drag handle ON the sheet.
                     // Let's fade it out or slide it down?
                     // Let's try sliding it down too.
                     AnimatedContainer(
                       duration: const Duration(milliseconds: 300),
                       height: _isNavHidden ? 0 : 4, // Collapse it?
                       width: 40,
                       margin: EdgeInsets.only(bottom: _isNavHidden ? 0 : 4),
                       decoration: BoxDecoration(
                         color: _isNavHidden ? Colors.transparent : Colors.grey[300],
                         borderRadius: BorderRadius.circular(2),
                       ),
                     ),
                     
                     Container(
                       width: 50, height: 24,
                       decoration: const BoxDecoration(
                         color: AppColors.darkBlue,
                         borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                       ),
                       child: AnimatedRotation(
                         turns: _isNavHidden ? 0.5 : 0, // Rotate 180 (0.5 turns) if hidden (to point UP)
                         duration: const Duration(milliseconds: 300),
                         child: const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20),
                       ),
                     )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required IconData selectedIcon, required String label, required int index}) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        height: 60, // Fixed height to keep alignment consistent
        width: 70, // Fixed width for wider touch area and centering
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: const Color(0xFFF1F4FF), 
                borderRadius: BorderRadius.circular(12),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: AppColors.darkBlue, 
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: isSelected ? AppColors.darkBlue : AppColors.darkGrey,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500, // Bold for selected
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return const SizedBox.shrink(); // Handled in custom navigation bar stack
  }

  // RE-REFACTORED _buildBottomNavigationBar to include text in center:
  /*
     ...
     _buildNavItem(...),
     const SizedBox(width: 10), // Spacer
     Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end, // Align bottom
        children: [
           SizedBox(height: 30), // Space for the FAB top part
           Text("Upload", style: ...),
        ]
     ),
     const SizedBox(width: 10),
     ...
  */

}
