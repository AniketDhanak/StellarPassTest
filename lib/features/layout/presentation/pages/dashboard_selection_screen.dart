import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/assets_constants.dart';
import '../../../../core/constants/colors.dart';
import '../bloc/layout_bloc.dart';
import '../bloc/layout_event.dart';
import '../bloc/layout_state.dart';
import 'main_layout_screen.dart';

class DashboardSelectionScreen extends StatelessWidget {
  const DashboardSelectionScreen({super.key});

  void _select(
    BuildContext context,
    AppRole role,
    NavigationStyle style,
  ) {
    context.read<LayoutBloc>().add(
          SetDashboardEvent(role: role, navigationStyle: style),
        );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainLayoutScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),

              // Logo
              SvgPicture.asset(
                AssetsConstants.sp1Logo,
                height: 48,
                colorFilter: const ColorFilter.mode(
                  AppColors.memberBlue,
                  BlendMode.srcIn,
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'Welcome to Stellar Pass',
                style: GoogleFonts.chakraPetch(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                'Select your dashboard to continue',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 48),

              // Member card
              _DashboardCard(
                onTap: () => _select(
                  context,
                  AppRole.member,
                  NavigationStyle.standard,
                ),
                background: AppColors.memberBlue,
                logoAsset: AssetsConstants.sp1Logo,
                logoColor: Colors.white,
                title: 'Member Dashboard',
                subtitle: 'Standard bottom navigation',
                badgeLabel: 'Member',
                badgeColor: Colors.white.withValues(alpha: 0.2),
                badgeTextColor: Colors.white,
              ),

              const SizedBox(height: 20),

              // Coach card
              _DashboardCard(
                onTap: () => _select(
                  context,
                  AppRole.coach,
                  NavigationStyle.floating,
                ),
                background: AppColors.darkBlue,
                logoAsset: AssetsConstants.sp2LogoDark,
                logoColor: Colors.white,
                title: 'Coach Dashboard',
                subtitle: 'Floating black navigation',
                badgeLabel: 'Coach',
                badgeColor: AppColors.greenAccent.withValues(alpha: 0.25),
                badgeTextColor: AppColors.greenAccent,
              ),

              const Spacer(),

              Text(
                'v1.0.0',
                style: GoogleFonts.outfit(
                  fontSize: 11,
                  color: AppColors.textSecondary.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final VoidCallback onTap;
  final Color background;
  final String logoAsset;
  final Color logoColor;
  final String title;
  final String subtitle;
  final String badgeLabel;
  final Color badgeColor;
  final Color badgeTextColor;

  const _DashboardCard({
    required this.onTap,
    required this.background,
    required this.logoAsset,
    required this.logoColor,
    required this.title,
    required this.subtitle,
    required this.badgeLabel,
    required this.badgeColor,
    required this.badgeTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: background.withValues(alpha: 0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            // Logo circle
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(14),
              child: SvgPicture.asset(
                logoAsset,
                fit: BoxFit.contain,
                colorFilter: ColorFilter.mode(logoColor, BlendMode.srcIn),
              ),
            ),

            const SizedBox(width: 20),

            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      badgeLabel,
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: badgeTextColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: GoogleFonts.chakraPetch(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),

            // Arrow
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
