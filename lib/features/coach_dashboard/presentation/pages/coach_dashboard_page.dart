import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/assets_constants.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/text_styles.dart';
import '../widgets/income_chart.dart';
import '../widgets/session_chart.dart';

class CoachDashboardPage extends StatefulWidget {
  const CoachDashboardPage({super.key});

  @override
  State<CoachDashboardPage> createState() => _CoachDashboardPageState();
}

class _CoachDashboardPageState extends State<CoachDashboardPage> {
  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Referral code "$text" copied to clipboard!'),
        backgroundColor: AppColors.textDark,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget _buildAssetIcon(
    String assetPath, {
    double size = 16,
    Color? color,
  }) {
    if (assetPath.endsWith('.svg')) {
      return SvgPicture.asset(
        assetPath,
        width: size,
        height: size,
        colorFilter: color != null
            ? ColorFilter.mode(color, BlendMode.srcIn)
            : null,
      );
    }
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      color: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildPerformanceSection(),
              const SizedBox(height: 20),
              _buildQuickBalanceCard(context),
              const SizedBox(height: 20),
              _buildProgressCard(),
              const SizedBox(height: 24),
              _buildIncomeSection(),
              const SizedBox(height: 24),
              _buildSessionSection(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // 1. Header Widget
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, Doni',
              style: AppTextStyles.titleBold.copyWith(fontSize: 22),
            ),
          ],
        ),
        Row(
          children: [
            // Bell Notification — SVG has its own circular white bg + dark icon
            _buildAssetIcon(AssetsConstants.sp2NotificationDark, size: 36),
            const SizedBox(width: 8),
            // Profile — SVG has its own circular white bg + dark icon
            _buildAssetIcon(AssetsConstants.sp2ProfileDark, size: 36),
          ],
        ),
      ],
    );
  }

  // 2. Today's Performance Horizontal scroll section
  Widget _buildPerformanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's Perfomance",
          style: AppTextStyles.titleBold.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildPerformanceItemCard(
                iconAsset: AssetsConstants.sp2CalenderIcCoach,
                iconColor: const Color(0xFFFF647C),
                value: '678',
                label: 'Total Sessions',
                iconSize: 18
              ),
              const SizedBox(width: 12),
              _buildPerformanceItemCard(
                iconAsset: AssetsConstants.sp2WalletIc,
                // iconColor: const Color(0xFF00A3FF),
                value: '1.345.600',
                label: 'Total Fee',
                iconSize: 18
              ),
              const SizedBox(width: 12),
              _buildPerformanceItemCard(
                iconAsset: AssetsConstants.sp2Star,
                iconColor: const Color(0xFFFFC107),
                value: '225.000',
                label: 'Total Bonus',
                iconSize: 18,
              ),
              const SizedBox(width: 12),
              _buildPerformanceItemCard(
                iconAsset: AssetsConstants.sp2Users,
                iconColor: Colors.orange,
                value: '34',
                label: 'Total Regular',
                iconSize: 18
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceItemCard({
    String? iconAsset,
    IconData? iconData,
     Color? iconColor,
    required String value,
    required String label,
    double iconSize = 22,
  }) {
    final Widget iconWidget = iconData != null
        ? Icon(iconData, color: iconColor, size: iconSize)
        : _buildAssetIcon(iconAsset!, size: iconSize, color: iconColor);

    return Container(
      width: 120,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[150] ?? Colors.grey[200]!, width: 1),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              iconWidget,
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }

  // 3. Quick Balance info card (Stellar Cash, Points, Referral, Basic badge)
  Widget _buildQuickBalanceCard(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFEFF1ED),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Metrics
          Expanded(
            child: Row(
              children: [
                // Cash
                Expanded(
                  child: _buildQuickBalanceItem(
                    iconAsset: AssetsConstants.sp2LogoDark,
                    value: '15.000',
                    label: 'Stellar Cash',
                    size: 16,
                  ),
                ),
                // Points
                Expanded(
                  child: _buildQuickBalanceItem(
                    iconAsset: AssetsConstants.sp2Coin,
                    value: '2300',
                    label: 'Points',
                    size: 16,
                  ),
                ),
                // Referral
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _buildAssetIcon(
                            AssetsConstants.sp2DirectUp,
                            size: 16,
                            color: AppColors.textDark,
                            
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Ziqjjeno',
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(width: 4),
                          GestureDetector(
                            onTap: () => _copyToClipboard(context, 'Ziqjjeno'),
                            child: const Icon(Icons.copy_rounded, size: 12, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                      Row(
                        
                        children: [
                        Icon(Icons.abc, color: Colors.transparent,),
                          Text(
                            'Referral Code',
                            style: GoogleFonts.outfit(fontSize: 9, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Basic Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.darkBg,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Basic',
              style: GoogleFonts.outfit(
                fontSize: 11,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickBalanceItem({
    required String iconAsset,
    required String value,
    required String label,
    Color? color,
    required double size
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildAssetIcon(iconAsset, size: size, color: color),
            const SizedBox(width: 4),
            Text(
              value,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Icon(Icons.abc, color: Colors.transparent,),
            Text(
              label,
              style: GoogleFonts.outfit(fontSize: 9, color: AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  // 4. Progress Card (Fatloss Class)
  Widget _buildProgressCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!, width: 1),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fatloss Class',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Power Progression',
                    style: AppTextStyles.cardTitleBold.copyWith(fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Tooltip and Progress Bar
          Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                children: [
                  const SizedBox(height: 28),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.45,
                      minHeight: 8,
                      backgroundColor: Colors.blue.withValues(alpha: 0.1),
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.memberBlue),
                    ),
                  ),
                ],
              ),
              // Gold star target marker at the end of the bar
              Positioned(
                right: 0,
                bottom: 5,
                child: Image.asset(
                  AssetsConstants.sp2Gold,
                  width: 34,
                  height: 38,
                ),
              ),
              // Floating tooltip representing 45%
              Positioned(
                left: MediaQuery.of(context).size.width * 0.32,
                top: 0,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.memberBlue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '45%',
                        style: GoogleFonts.outfit(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    CustomPaint(
                      size: const Size(6, 4),
                      painter: TrianglePainter(AppColors.memberBlue),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          RichText(
            text: TextSpan(
              style: AppTextStyles.bodyRegular.copyWith(color: AppColors.textDark),
              children: const [
                TextSpan(
                  text: '213 more sessions',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: ', you will be Advanced Coach'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 5. Daily Income Time Section
  Widget _buildIncomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Income Time',
                  style: AppTextStyles.titleBold.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 2),
                Text(
                  'vs 7 days before',
                  style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textSecondary),
                ),
              ],
            ),
            // Filter dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Row(
                children: [
                  Text(
                    '7 Days',
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.textDark),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Income stats banner
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey[150] ?? Colors.grey[200]!, width: 1),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Total income
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total income (Last 7 Days)',
                    style: GoogleFonts.outfit(fontSize: 10, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rp 1.575.000',
                    style: GoogleFonts.outfit(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.greenAccent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.all(Radius.circular(12))
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildAssetIcon(
                          AssetsConstants.sp2ChartLineUp,
                          size: 12,
                          color: AppColors.greenAccent,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Increased',
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColors.greenAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // Middle: growth indicator
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.greenAccent.withValues(alpha: 0.15),
                      child: _buildAssetIcon(
                        AssetsConstants.sp2ArrowElbowRight,
                        size: 16,
                        color: AppColors.greenAccent,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '+Rp 175.000',
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.greenAccent,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            _buildAssetIcon(
                              AssetsConstants.sp2DirectUp,
                              size: 12,
                              color: AppColors.greenAccent,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '12.5%',
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.greenAccent,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'vs Previous 7 days',
                          style: GoogleFonts.outfit(fontSize: 9, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Right: last vs previous comparison
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Last 7 days',
                    style: GoogleFonts.outfit(fontSize: 10, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Rp 1.575.000',
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Previous 7 days',
                    style: GoogleFonts.outfit(fontSize: 10, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Rp 1.400.000',
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const IncomeChart(),
        const SizedBox(height: 8),
        // Subtext comparison info
        Row(
          children: [
            _buildAssetIcon(
              AssetsConstants.sp2Vector,
              size: 12,
              color: AppColors.textSecondary,
            ),
            const SizedBox(width: 4),
            Text(
              'Data compared with the previous 7 Days (27 Apr - 3 May)',
              style: GoogleFonts.outfit(fontSize: 9, color: AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  // 6. Daily Session Section
  Widget _buildSessionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Daily Session',
              style: AppTextStyles.titleBold.copyWith(fontSize: 18),
            ),
            // Year filter dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Row(
                children: [
                  Text(
                    '2023',
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.textDark),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Active metric row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Active Member',
                  style: GoogleFonts.outfit(fontSize: 10, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 4),
                Text(
                  '254',
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  children: [
                    _buildAssetIcon(
                      AssetsConstants.sp2DirectUp,
                      size: 12,
                      color: AppColors.greenAccent,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '1.3%',
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.greenAccent,
                      ),
                    ),
                  ],
                ),
                Text(
                  'VS LAST MONTH',
                  style: GoogleFonts.outfit(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        const SessionChart(),
      ],
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
