import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_bottom_nav.dart';
import 'home_screen.dart';
import 'government_screen.dart';
import 'cough_screen.dart';
import 'upload_screen.dart';
import 'monitor_screen.dart';
import 'profile_screen.dart';
import 'emergency_screen.dart';
import 'tb_map_screen.dart';
import 'chatbot_screen.dart';
import 'orchestrator_screen.dart';

class PatientMainScreen extends StatefulWidget {
  const PatientMainScreen({super.key});

  @override
  State<PatientMainScreen> createState() => _PatientMainScreenState();
}

class _PatientMainScreenState extends State<PatientMainScreen> {
  int _selectedIndex = 0;
  Offset? _fabPosition;

  final GlobalKey<HomeScreenState> _homeKey = GlobalKey<HomeScreenState>();

  late final List<Widget> _screens = [
    HomeScreen(key: _homeKey),
    const CoughScreen(),
    const MonitorScreen(),
    const TBMapScreen(),
    const GovernmentScreen(),
    const ChatbotScreen(),
    const OrchestratorScreen(),
    const ProfileScreen(),
  ];

  void _onHailMaryPressed() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _EmergencyConfirmDialog(
        onConfirm: () {
          Navigator.pop(ctx);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EmergencyScreen(),
            ),
          );
        },
        onCancel: () => Navigator.pop(ctx),
      ),
    );
  }

  void _onUploadPressed() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const UploadScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 380),
      ),
    ).then((_) {
      // After returning from upload, trigger a dashboard refresh
      if (_selectedIndex == 0 && mounted) {
        _homeKey.currentState?.loadDashboardData();
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    // Initial position: left side, above the bottom nav to avoid overlap with fixed FAB
    _fabPosition ??= Offset(16, screenSize.height - 180);

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true, // Crucial for floating nav bar
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedIndex,
            children: _screens,
          ),
          // ── Upload (+) FAB ─────────────────────────────────────
          Positioned(
            right: 16,
            bottom: 100,
            child: _UploadFab(onTap: _onUploadPressed),
          ),
          // ── Emergency (draggable) FAB ──────────────────────────
          Positioned(
            right: 16,
            bottom: 175,
            child: SizedBox(
              width: 56,
              height: 56,
              child: FloatingActionButton(
                heroTag: 'hailmary_fab',
                onPressed: _onHailMaryPressed,
                backgroundColor: AppColors.emergency,
                elevation: 8,
                shape: const CircleBorder(),
                child: const Icon(Icons.medical_services_rounded, color: Colors.white, size: 28),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          CustomNavItem(icon: Icons.home_rounded, label: 'Home'),
          CustomNavItem(icon: Icons.graphic_eq_rounded, label: 'Cough'),
          CustomNavItem(icon: Icons.timeline_rounded, label: 'Monitor'),
          CustomNavItem(icon: Icons.map_rounded, label: 'Map'),
          CustomNavItem(icon: Icons.account_balance_rounded, label: 'Gov'),
          CustomNavItem(icon: Icons.chat_bubble_rounded, label: 'Chat'),
          CustomNavItem(icon: Icons.analytics_rounded, label: 'Diagnosis'),
          CustomNavItem(icon: Icons.person_rounded, label: 'Profile'),
        ],
      ),
    );
  }
}

// ── Upload FAB Widget ─────────────────────────────────────────
class _UploadFab extends StatefulWidget {
  final VoidCallback onTap;
  const _UploadFab({required this.onTap});
  @override
  State<_UploadFab> createState() => _UploadFabState();
}

class _UploadFabState extends State<_UploadFab> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;
  late final Animation<double> _glow;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _scale = Tween<double>(begin: 1.0, end: 1.07).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
    _glow = Tween<double>(begin: 6.0, end: 18.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => GestureDetector(
        onTap: widget.onTap,
        child: Transform.scale(
          scale: _scale.value,
          child: Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF5B8DEF), Color(0xFF3B6FD4)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF3B6FD4).withOpacity(0.55),
                  blurRadius: _glow.value,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.add_rounded, color: Colors.white, size: 26),
                Text(
                  'Upload',
                  style: GoogleFonts.inter(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: Colors.white.withOpacity(0.9),
                    letterSpacing: 0.5,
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

// ── Emergency Confirm Dialog ──────────────────────────────────
class _EmergencyConfirmDialog extends StatelessWidget {
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const _EmergencyConfirmDialog({
    required this.onConfirm,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: AppColors.emergency.withValues(alpha: 0.15),
                blurRadius: 40,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.emergencyLight,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.emergency_rounded,
                  color: AppColors.emergency,
                  size: 32,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Trigger Emergency?',
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'This will alert health services and log an emergency event.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onCancel,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        side: BorderSide(color: AppColors.divider),
                      ),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onConfirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.emergency,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'Confirm',
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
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
}
