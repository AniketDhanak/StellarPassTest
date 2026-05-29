import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/assets_constants.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/text_styles.dart';
import '../../../coach_dashboard/presentation/pages/coach_dashboard_page.dart';
import '../../../member_home/presentation/pages/member_home_page.dart';
import '../bloc/layout_bloc.dart';
import '../bloc/layout_event.dart';
import '../bloc/layout_state.dart';

class MainLayoutScreen extends StatelessWidget {
  const MainLayoutScreen({super.key});

  // Coach nav tab asset paths in order: Home, Team, Scan, Analytics, Menu
  static const List<String> _coachNavAssets = [
    AssetsConstants.sp2Vector,
    AssetsConstants.sp2Users,
    AssetsConstants.sp2ScanCode,
    AssetsConstants.sp2BarChartAlt2,
    AssetsConstants.sp2MoreApp,
  ];

  // Member nav tab asset paths in order: Home, Package, Session(FAB), Merchant, Coach List
  static const List<String> _memberNavAssets = [
    AssetsConstants.sp1Home,
    AssetsConstants.sp1Package,
    AssetsConstants.sp1Logo,
    AssetsConstants.sp1Merchant,
    AssetsConstants.sp1ContactList,
  ];

  Widget _buildNavAssetIcon(String assetPath, Color color, double size) {
    if (assetPath.endsWith('.svg')) {
      return SvgPicture.asset(
        assetPath,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    }
    return Image.asset(assetPath, width: size, height: size, color: color);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, state) {
        final isMember = state.role == AppRole.member;
        final isFloatingStyle = state.navigationStyle == NavigationStyle.floating;

        Widget activePage;
        if (state.tabIndex == 0) {
          activePage = isMember ? const MemberHomePage() : const CoachDashboardPage();
        } else {
          activePage = _buildTabPlaceholder(state.tabIndex, isMember);
        }

        // Member + standard nav → proper Scaffold with FAB + AnimatedBottomNavigationBar
        if (isMember && !isFloatingStyle) {
          return _buildMemberStandardLayout(context, state, activePage);
        }

        // Coach standard or either role floating → custom Stack layout
        final double bottomInset = MediaQuery.of(context).padding.bottom;
        final double bodyBottomPad = isFloatingStyle ? 0.0 : 75.0 + bottomInset;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              Positioned.fill(
                child: Padding(
                  padding: EdgeInsets.only(bottom: bodyBottomPad),
                  child: activePage,
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: isFloatingStyle
                    ? _buildFloatingCapsuleBar(context, state)
                    : _buildCoachStandardBar(context, state),
              ),
            ],
          ),
        );
      },
    );
  }

  // ── Member Standard Layout ──────────────────────────────────────────────────

  Widget _buildMemberStandardLayout(
    BuildContext context,
    LayoutState state,
    Widget activePage,
  ) {
    final isSessionActive = state.tabIndex == 2;

    // Bar has 4 items (no Session); map tab index to bar index
    // tab 0→bar 0, tab 1→bar 1, tab 2(FAB)→-1, tab 3→bar 2, tab 4→bar 3
    final int barActiveIndex = state.tabIndex < 2
        ? state.tabIndex
        : state.tabIndex > 2
            ? state.tabIndex - 1
            : -1;

    const List<String> barLabels = ['Home', 'Package', 'Merchant', 'Coach List'];
    final List<String> barAssets = [
      _memberNavAssets[0], // Home
      _memberNavAssets[1], // Package
      _memberNavAssets[3], // Merchant
      _memberNavAssets[4], // Coach List
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: activePage,
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            context.read<LayoutBloc>().add(const ChangeTabEvent(2)),
        backgroundColor: Colors.white,
        elevation: 6,
        shape: const CircleBorder(),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSessionActive
                ? AppColors.memberBlue.withValues(alpha: 0.1)
                : Colors.white,
            border: Border.all(
              color:
                  isSessionActive ? AppColors.memberBlue : AppColors.cardBorderBlue,
              width: 1.5,
            ),
          ),
          padding: const EdgeInsets.all(10),
          child: SvgPicture.asset(
            _memberNavAssets[2],
            fit: BoxFit.contain,
            colorFilter: const ColorFilter.mode(
              AppColors.memberBlue,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        itemCount: 4,
        tabBuilder: (int barIndex, bool _) {
          // Map bar index to tab index for active check
          final tabIdx = barIndex < 2 ? barIndex : barIndex + 1;
          final isActive = state.tabIndex == tabIdx;
          final color = isActive
              ? AppColors.memberOrange
              : AppColors.textSecondary.withValues(alpha: 0.6);

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildNavAssetIcon(barAssets[barIndex], color, 22),
              const SizedBox(height: 4),
              Text(
                barLabels[barIndex],
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  color: color,
                ),
              ),
            ],
          );
        },
        activeIndex: barActiveIndex,
        gapLocation: GapLocation.center,
        notchSmoothness: NotchSmoothness.verySmoothEdge,
        backgroundColor: Colors.white,
        splashColor: AppColors.memberOrange.withValues(alpha: 0.15),
        splashSpeedInMilliseconds: 300,
        leftCornerRadius: 24.0,
        rightCornerRadius: 24.0,
        height: 70,
        onTap: (barIndex) {
          final tabIdx = barIndex < 2 ? barIndex : barIndex + 1;
          context.read<LayoutBloc>().add(ChangeTabEvent(tabIdx));
        },
      ),
    );
  }

  // ── Tab placeholder ─────────────────────────────────────────────────────────

  Widget _buildTabPlaceholder(int index, bool isMember) {
    final tabs = isMember
        ? ['Home', 'Package', 'Session', 'Merchant', 'Coach List']
        : ['Home', 'Team', 'Scan', 'Analytics', 'Menu'];
    final tabName = tabs[index];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(tabName, style: AppTextStyles.titleBold),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getTabIcon(index, isMember),
              size: 80,
              color: isMember ? AppColors.memberBlue : AppColors.greenAccent,
            ),
            const SizedBox(height: 16),
            Text('$tabName Screen', style: AppTextStyles.titleBold),
            const SizedBox(height: 8),
            Text(
              'Replace this page content with the details of $tabName',
              style: AppTextStyles.bodyRegular,
            ),
          ],
        ),
      ),
    );
  }

  IconData _getTabIcon(int index, bool isMember) {
    if (isMember) {
      switch (index) {
        case 0: return Icons.home_rounded;
        case 1: return Icons.shopping_bag_outlined;
        case 2: return Icons.sync_rounded;
        case 3: return Icons.storefront_outlined;
        case 4: return Icons.people_outline_rounded;
        default: return Icons.home_rounded;
      }
    } else {
      switch (index) {
        case 0: return Icons.grid_view_rounded;
        case 1: return Icons.people_outline_rounded;
        case 2: return Icons.qr_code_scanner_rounded;
        case 3: return Icons.bar_chart_rounded;
        case 4: return Icons.menu_rounded;
        default: return Icons.grid_view_rounded;
      }
    }
  }

  // ── Coach Standard Bottom Bar ────────────────────────────────────────────────

  Widget _buildCoachStandardBar(BuildContext context, LayoutState state) {
    const activeColor = AppColors.memberBlue;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 75,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: _buildStandardItem(
                    context: context,
                    index: 0,
                    iconAsset: _coachNavAssets[0],
                    label: 'Home',
                    state: state,
                    activeColor: activeColor,
                  ),
                ),
                Expanded(
                  child: _buildStandardItem(
                    context: context,
                    index: 1,
                    iconAsset: _coachNavAssets[1],
                    label: 'Team',
                    state: state,
                    activeColor: activeColor,
                  ),
                ),
                const SizedBox(width: 76),
                Expanded(
                  child: _buildStandardItem(
                    context: context,
                    index: 3,
                    iconAsset: _coachNavAssets[3],
                    label: 'Analytics',
                    state: state,
                    activeColor: activeColor,
                  ),
                ),
                Expanded(
                  child: _buildStandardItem(
                    context: context,
                    index: 4,
                    iconAsset: _coachNavAssets[4],
                    label: 'Menu',
                    state: state,
                    activeColor: activeColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: -(60.0 + 10.0),
          left: 0,
          right: 0,
          child: Center(
            child: _buildCoachCenterButton(context, state),
          ),
        ),
      ],
    );
  }

  Widget _buildStandardItem({
    required BuildContext context,
    required int index,
    required String iconAsset,
    required String label,
    required LayoutState state,
    required Color activeColor,
  }) {
    final isSelected = state.tabIndex == index;
    final color =
        isSelected ? activeColor : AppColors.textSecondary.withValues(alpha: 0.7);

    return InkWell(
      onTap: () => context.read<LayoutBloc>().add(ChangeTabEvent(index)),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildNavAssetIcon(iconAsset, color, 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoachCenterButton(BuildContext context, LayoutState state) {
    final isSelected = state.tabIndex == 2;
    const activeColor = AppColors.memberBlue;

    return GestureDetector(
      onTap: () => context.read<LayoutBloc>().add(const ChangeTabEvent(2)),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? activeColor.withValues(alpha: 0.1) : Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? activeColor : AppColors.cardBorderBlue,
              width: 1.5,
            ),
          ),
          child: Center(
            child: _buildNavAssetIcon(_coachNavAssets[2], activeColor, 24),
          ),
        ),
      ),
    );
  }

  // ── Floating Capsule Bar ─────────────────────────────────────────────────────

  Widget _buildFloatingCapsuleBar(BuildContext context, LayoutState state) {
    final isMember = state.role == AppRole.member;

    final memberLabels = ['Home', 'Package', 'Session', 'Merchant', 'Coach'];
    final coachLabels = ['Home', 'Team', 'Scan', 'Stats', 'Menu'];

    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 25),
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: AppColors.darkBlue,
          borderRadius: BorderRadius.circular(36),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(5, (index) {
            final isSelected = state.tabIndex == index;
            final label = isMember ? memberLabels[index] : coachLabels[index];

            final iconColor = isSelected
                ? AppColors.darkBlue
                : Colors.white.withValues(alpha: 0.55);
            final Widget iconWidget = _buildNavAssetIcon(
              isMember ? _memberNavAssets[index] : _coachNavAssets[index],
              iconColor,
              20,
            );

            if (isSelected) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    iconWidget,
                    const SizedBox(width: 8),
                    Text(
                      label,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBlue,
                      ),
                    ),
                  ],
                ),
              );
            } else {
              return GestureDetector(
                onTap: () =>
                    context.read<LayoutBloc>().add(ChangeTabEvent(index)),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    color: Color(0xFF1E2633),
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: iconWidget),
                ),
              );
            }
          }),
        ),
      ),
    );
  }

}
