import 'package:flutter/material.dart';
import '../core/app_routes.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // 🛡️ PopScope intercepts the physical/system back button
    return PopScope(
      canPop: false, // Prevents going back to the Login/Splash screen
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        // ✅ Redirects specifically to the User Type Selection portal
        Navigator.pushReplacementNamed(context, AppRoutes.userType);
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF1F5F9), // Modern slate background
        body: Column(
          children: [
            // 🔵 PREMIUM CURVED HEADER
            _buildModernHeader(),

            const SizedBox(height: 10),

            // 🔹 ACTION GRID
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 0.9, // Slightly taller for better text spacing
                physics: const BouncingScrollPhysics(),
                children: [
                  _DashboardTile(
                    title: 'Search Bank',
                    subtitle: 'Find blood nearby',
                    emoji: '🔍',
                    icon: Icons.search_rounded,
                    color: Colors.blue,
                    onTap: () => Navigator.pushNamed(context, '/search-blood-bank'),
                  ),
                  _DashboardTile(
                    title: 'Book Blood',
                    subtitle: 'Emergency request',
                    emoji: '🩸',
                    icon: Icons.bloodtype_rounded,
                    color: Colors.red,
                    onTap: () => Navigator.pushNamed(context, '/blood-booking'),
                  ),
                  _DashboardTile(
                    title: 'Donation Camp',
                    subtitle: 'Join a drive',
                    emoji: '⛺',
                    icon: Icons.campaign_rounded,
                    color: Colors.orange,
                    onTap: () => Navigator.pushNamed(context, '/camp-registration'),
                  ),
                  _DashboardTile(
                    title: 'Registration',
                    subtitle: 'Become a hero',
                    emoji: '✍️',
                    icon: Icons.app_registration_rounded,
                    color: Colors.teal,
                    onTap: () => Navigator.pushNamed(context, '/donor-registration'),
                  ),
                  _DashboardTile(
                    title: 'Medical Report',
                    subtitle: 'Check health stats',
                    emoji: '📊',
                    icon: Icons.assignment_rounded,
                    color: Colors.purple,
                    onTap: () => Navigator.pushNamed(context, '/donor-report'),
                  ),
                  _DashboardTile(
                    title: 'Camp Status',
                    subtitle: 'Track approval',
                    emoji: '✅',
                    icon: Icons.verified_user_rounded,
                    color: Colors.indigo,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.campStatusRoute),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D47A1), Color(0xFF1E88E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x440D47A1),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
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
                      'EmergeCare 🚑',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Hello, User 👋',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white24, width: 2),
                  ),
                  child: const CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white12,
                    child: Icon(Icons.person_outline, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            // Glassmorphic Info Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.white24),
              ),
              child: const Row(
                children: [
                  Icon(Icons.volunteer_activism, color: Colors.white70, size: 20),
                  SizedBox(width: 12),
                  Text(
                    'Ready to save a life today? ❤️',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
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
}

class _DashboardTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardTile({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 24, color: color),
                    ),
                    Text(emoji, style: const TextStyle(fontSize: 22)),
                  ],
                ),
                const Spacer(),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}