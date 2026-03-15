import 'package:flutter/material.dart';
import '../core/app_routes.dart'; // Ensure this points to your routes file
import 'update_blood_stock.dart';
import 'camp_requests.dart';
import 'donor_list_staff.dart';

class StaffDashboard extends StatelessWidget {
  const StaffDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // 🛡️ PopScope intercepts the physical/system back button
    return PopScope(
      canPop: false, // Prevents closing the app or going back to Login
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        // ✅ Redirects specifically to the User Type Selection portal
        Navigator.pushReplacementNamed(context, AppRoutes.userType);
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FAFB), // Clean off-white
        body: Column(
          children: [
            // 🔴 DYNAMIC GRADIENT HEADER
            _buildPremiumHeader(context),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 30),

                    // 🖼️ CENTERED LOGO (With subtle glow)
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFB71C1C).withOpacity(0.1),
                            blurRadius: 40,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/images/raktsetu_logo.png',
                        height: 160,
                        fit: BoxFit.contain,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ⭐ STAFF PORTAL LABEL
                    Column(
                      children: [
                        const Text(
                          'BEED BLOOD HOSPITAL',
                          style: TextStyle(
                            fontSize: 14,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w900,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          height: 2,
                          width: 40,
                          color: const Color(0xFFB71C1C),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    // 🔹 INTERACTIVE TILES
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          _buildActionCard(
                            context,
                            title: 'Update Blood Stock',
                            subtitle: 'Real-time inventory management',
                            icon: Icons.opacity_rounded,
                            color: const Color(0xFFB71C1C),
                            target: const UpdateBloodStock(),
                          ),
                          const SizedBox(height: 18),
                          _buildActionCard(
                            context,
                            title: 'Camp Requests',
                            subtitle: 'Review & schedule blood drives',
                            icon: Icons.campaign_rounded,
                            color: const Color(0xFFE53935),
                            target: const CampRequests(),
                          ),
                          const SizedBox(height: 18),
                          _buildActionCard(
                            context,
                            title: 'Donor Records',
                            subtitle: 'Access secure donor database',
                            icon: Icons.contact_page_rounded,
                            color: const Color(0xFFC62828),
                            target: const StaffDonorList(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- PREMIUM UI HELPERS ---

  Widget _buildPremiumHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(28, 70, 28, 45),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF8E0000), Color(0xFFD32F2F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x55B71C1C),
            blurRadius: 25,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back,',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  Text(
                    'Staff Portal',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: -1,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  // 🔙 LOGOUT/SWITCH PORTAL BUTTON
                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, AppRoutes.userType);
                    },
                    icon: const Icon(Icons.logout_rounded, color: Colors.white70),
                    tooltip: 'Switch Portal',
                  ),
                  const SizedBox(width: 8),
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person_outline, color: Colors.white),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget target,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => target),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(icon, size: 28, color: color),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Colors.grey.shade300,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}