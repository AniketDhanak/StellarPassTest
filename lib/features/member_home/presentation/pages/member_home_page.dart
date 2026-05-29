import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/assets_constants.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/text_styles.dart';

class MemberHomePage extends StatefulWidget {
  const MemberHomePage({super.key});

  @override
  State<MemberHomePage> createState() => _MemberHomePageState();
}

class _MemberHomePageState extends State<MemberHomePage> {
  int _bannerIndex = 0;
  final PageController _bannerController = PageController();

  @override
  void dispose() {
    _bannerController.dispose();
    super.dispose();
  }

  void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Referral code "$text" copied to clipboard!'),
        backgroundColor: AppColors.memberOrange,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isWide = screenWidth > 600;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildBalanceCard(context, isWide),
              const SizedBox(height: 20),
              _buildReferralBannerCarousel(),
              const SizedBox(height: 20),
              _buildProgressStopCard(),
              const SizedBox(height: 16),
              _buildExerciseTimeCard(),
              const SizedBox(height: 24),
              _buildSuggestedPackageSection(),
              const SizedBox(height: 24),
              _buildPopularPackageSection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 1. Header Widget
  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        // Avatar with Fallback
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.grey[350],
          backgroundImage: const AssetImage(AssetsConstants.sp1PointsIc),
          child:  Align(
            alignment: Alignment.center,
            // Show letters if image not loaded/missing
            child: Image.asset(
              AssetsConstants.sp1ProfilePic
            )
          ),
        ),
        const SizedBox(width: 12),
        // Profile Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ZIQI JENO',
                style: AppTextStyles.titleBold.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 2),
              Text(
                'Coach : Joe Halawa',
                style: AppTextStyles.bodyRegular.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        // Scanner Icon Button
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border.all(color: Colors.grey[200]!, width: 1),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Image.asset(AssetsConstants.sp1Scan, width: 24, height: 24),
            padding: EdgeInsets.zero,
            onPressed: () {},
          ),
        ),
        const SizedBox(width: 8),
        // Notification bell inside orange circle
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.memberOrange.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset(
                AssetsConstants.sp1Notifications,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.memberOrange,
                  BlendMode.srcIn,
                ),
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  // 2. Balance Card (contains Cash, Points, Referral, Share, QR code)
 Widget _buildBalanceCard(BuildContext context, bool isWide) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      gradient: AppColors.stellarCashCardGradient,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.02),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    padding: const EdgeInsets.all(16.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// LEFT SIDE
        Expanded(
          flex: 6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// CASH + REFERRAL
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// CASH INFO
                  Expanded(
                    child: _buildBalanceMiniItem(
                      icon: Image.asset(AssetsConstants.sp1Logo1, fit: BoxFit.contain),
                      valueColor: AppColors.memberBlue,
                      value: '15.000',
                      label: 'Stellar Cash',
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// REFERRAL SECTION
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              AssetsConstants.sp1DirectUp,
                              width: 14,
                              height: 14,
                              fit: BoxFit.contain,
                            ),

                            const SizedBox(width: 4),

                            Expanded(
                              child: Text(
                                'Ziqjjeno',
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.referralCodeText,
                              ),
                            ),

                            const SizedBox(width: 6),

                            GestureDetector(
                              onTap: () =>
                                  _copyToClipboard(context, 'Ziqjjeno'),
                              child: Icon(
                                Icons.copy_rounded,
                                color: AppColors.textSecondary.withOpacity(0.8),
                                size: 16,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 4),

                        Text(
                          'Referral Code',
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.captionRegular.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// POINTS + BUTTON
              Row(
                children: [

                  Expanded(
                    child: _buildBalanceMiniItem(
                      icon: Image.asset(AssetsConstants.sp1PointsIc, fit: BoxFit.contain),
                      valueColor: AppColors.memberOrange,
                      value: '2300',
                      label: 'Points',
                    ),
                  ),

                  const SizedBox(width: 10),

                  Flexible(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: CircleAvatar(
                        radius: 11,
                        backgroundColor: Colors.white.withValues(alpha: 0.25),
                        child: const Icon(
                          Icons.share,
                          size: 13,
                          color: Colors.white,
                        ),
                      ),
                      label: Text(
                        'Share & Earn \$',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: GoogleFonts.chakraPetch(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.memberOrange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        /// DIVIDER
        Container(
          height: 100,
          width: 1,
          color: Colors.grey[200],
          margin: const EdgeInsets.symmetric(horizontal: 12),
        ),

        /// RIGHT SIDE QR
        Expanded(
          flex: 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey[200]!,
                    width: 1.5,
                  ),
                ),
                padding: const EdgeInsets.all(6),
                child: Image.asset(
                  AssetsConstants.image102,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const CustomQrWidget();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

 Widget _buildBalanceMiniItem({
    required Widget icon,
    required Color valueColor,
    required String value,
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(width: 14, height: 14, child: icon),
            const SizedBox(width: 4),
            Text(
              value,
              style: AppTextStyles.cardTitleBold.copyWith(
                color: valueColor,
                fontSize: 16,
              ),
            ),
          ],
        ),
        Text(
          label,
          style: AppTextStyles.captionRegular.copyWith(
            color: AppColors.textSecondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  // 3. Referral Banner Carousel
  Widget _buildReferralBannerCarousel() {
    return Column(
      children: [
        Container(
          height: 140,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: AppColors.referralGradient,
            image: DecorationImage(image: AssetImage(AssetsConstants.image1),fit: BoxFit.cover),
           
          ),
          child: Stack(
            children: [
              // Banner Content
              PageView.builder(
                controller: _bannerController,
                onPageChanged: (index) {
                  setState(() {
                    _bannerIndex = index;
                  });
                },
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text(
                        //   'KODE REFERRAL',
                        //   style: AppTextStyles.bannerTitle,
                        // ),
                        // const SizedBox(height: 6),
                        // Text(
                        //   'UNDANG TEMAN BERGABUNG JADI MEMBER STELLAR DENGAN KODE REFERRALMU, AUTO DAPAT GRATIS 1 SESI LATIHAN SETELAH TOP UP KODE REFERRAL KAMU WAJIB DIINPUT OLEH TEMAN KAMU DI APP MEREKA.',
                        //   style: AppTextStyles.bannerBody,
                        //   maxLines: 4,
                        //   overflow: TextOverflow.ellipsis,
                        // ),
                      ],
                    ),
                  );
                },
              ),
            
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Dots Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final isSelected = _bannerIndex == index;
            return Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? AppColors.memberOrange
                    : AppColors.textSecondary.withOpacity(0.3),
              ),
            );
          }),
        ),
      ],
    );
  }

  // 4. Progress Stop Alert Card
  Widget _buildProgressStopCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorderBlue, width: 1.5),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Don't let the progress stop!💪",
                style: AppTextStyles.cardTitleBold.copyWith(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "Renew your session package and continue your journey towards a healthier, stronger you",
            style: AppTextStyles.bodyRegular,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: SvgPicture.asset(AssetsConstants.sp1SwitchIc, height: 22,),
            label: Text(
              'Re-Buy Package',
              style: GoogleFonts.chakraPetch(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.memberBlue,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 5. Exercise Time Card
  Widget _buildExerciseTimeCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.exerciseBg,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "It's time to exercise!!",
                  style: GoogleFonts.chakraPetch(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.memberOrange,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodyRegular.copyWith(
                      color: AppColors.textDark,
                    ),
                    children: const [
                      TextSpan(text: 'Complete the session within '),
                      TextSpan(
                        text: '10 days',
                        style: TextStyle(
                          color: AppColors.memberBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(text: ' to get\n2 free sessions'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Yellow Bell Icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: SvgPicture.asset(
                AssetsConstants.sp1Notification2,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 6. Suggested Package Section
  Widget _buildSuggestedPackageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPackageHeader(
          title: "Suggested Package",
          headerColor: AppColors.memberBlue,
        ),
        const SizedBox(height: 8),
        _buildPackageItemCard(
          isSuggested: true,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 24,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.memberBlue,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 4),
            Container(
              width: 6,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
            Container(
              width: 6,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 7. Popular Package Section
  Widget _buildPopularPackageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Popular Package',
          style: AppTextStyles.titleBold.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 12),
        _buildPackageHeader(
          title: "This popular package for you",
          headerColor: AppColors.memberOrange,
        ),
        const SizedBox(height: 8),
        _buildPackageItemCard(
          isSuggested: false,
        ),
      ],
    );
  }

  Widget _buildPackageHeader({
    required String title,
    required Color headerColor,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: headerColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.chakraPetch(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: headerColor,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              'Buy Now',
              style: GoogleFonts.chakraPetch(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: headerColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPackageItemCard({required bool isSuggested}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Stellar Pass Regular Member',
            style: AppTextStyles.cardTitleBold.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '8 sessions',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.memberBlue,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '60 days',
                    style: GoogleFonts.chakraPetch(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.memberOrange,
                    ),
                  ),
                ],
              ),
              Text(
                'Rp 650.000',
                style: GoogleFonts.chakraPetch(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.greenAccent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Fallback QR code custom painter if asset missing
class CustomQrWidget extends StatelessWidget {
  const CustomQrWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(60, 60),
      painter: _QrPainter(),
    );
  }
}

class _QrPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    // Draw QR Code outer finder patterns (3 corner blocks)
    // Top-Left Finder
    canvas.drawRect(const Rect.fromLTWH(0, 0, 16, 16), paint);
    paint.color = Colors.white;
    canvas.drawRect(const Rect.fromLTWH(3, 3, 10, 10), paint);
    paint.color = Colors.black;
    canvas.drawRect(const Rect.fromLTWH(5, 5, 6, 6), paint);

    // Top-Right Finder
    canvas.drawRect(Rect.fromLTWH(size.width - 16, 0, 16, 16), paint);
    paint.color = Colors.white;
    canvas.drawRect(Rect.fromLTWH(size.width - 13, 3, 10, 10), paint);
    paint.color = Colors.black;
    canvas.drawRect(Rect.fromLTWH(size.width - 11, 5, 6, 6), paint);

    // Bottom-Left Finder
    canvas.drawRect(Rect.fromLTWH(0, size.height - 16, 16, 16), paint);
    paint.color = Colors.white;
    canvas.drawRect(Rect.fromLTWH(3, size.height - 13, 10, 10), paint);
    paint.color = Colors.black;
    canvas.drawRect(Rect.fromLTWH(5, size.height - 11, 6, 6), paint);

    // Draw some random data blocks to simulate a QR code
    canvas.drawRect(const Rect.fromLTWH(22, 2, 4, 4), paint);
    canvas.drawRect(const Rect.fromLTWH(28, 6, 8, 4), paint);
    canvas.drawRect(const Rect.fromLTWH(20, 14, 4, 8), paint);
    canvas.drawRect(const Rect.fromLTWH(8, 22, 8, 4), paint);
    canvas.drawRect(const Rect.fromLTWH(26, 22, 6, 6), paint);

    canvas.drawRect(Rect.fromLTWH(size.width - 24, size.height - 24, 8, 8), paint);
    canvas.drawRect(Rect.fromLTWH(size.width - 12, size.height - 22, 6, 4), paint);
    canvas.drawRect(Rect.fromLTWH(22, size.height - 10, 12, 4), paint);
    canvas.drawRect(Rect.fromLTWH(size.width - 26, 26, 4, 12), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
