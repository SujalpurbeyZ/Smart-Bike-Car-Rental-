import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'onboarding_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _fadeIn;
  late final Animation<Offset> _slideUp;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
    );
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(_fadeIn);
    _entranceController.forward();

    _navigationTimer = Timer(const Duration(seconds: 2), _openOnboarding);
  }

  void _openOnboarding() {
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const OnboardingPage()),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;
          final compact = height < 650;
          final emblemSize = (width * 0.42).clamp(128.0, 176.0).toDouble();

          return Stack(
            fit: StackFit.expand,
            children: [
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryLight,
                      AppColors.primary,
                      AppColors.primaryDark,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    stops: [0, 0.52, 1],
                  ),
                ),
              ),
              Positioned(
                top: -width * 0.24,
                right: -width * 0.2,
                child: _GlowCircle(diameter: width * 0.78),
              ),
              Positioned(
                bottom: height * 0.14,
                left: -width * 0.32,
                child: _GlowCircle(diameter: width * 0.76),
              ),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width < 360 ? 24 : 32,
                    vertical: compact ? 20 : 28,
                  ),
                  child: Column(
                    children: [
                      const Spacer(flex: 2),
                      FadeTransition(
                        opacity: reduceMotion
                            ? const AlwaysStoppedAnimation(1)
                            : _fadeIn,
                        child: SlideTransition(
                          position: reduceMotion
                              ? const AlwaysStoppedAnimation(Offset.zero)
                              : _slideUp,
                          child: Column(
                            children: [
                              _BrandEmblem(size: emblemSize),
                              SizedBox(height: compact ? 24 : 32),
                              Text(
                                'SAWARI',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.surface,
                                  fontSize: (width * 0.105)
                                      .clamp(34.0, 44.0)
                                      .toDouble(),
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 5,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                'Your journey, your way.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.surface.withValues(
                                    alpha: 0.88,
                                  ),
                                  fontSize: width < 360 ? 14 : 16,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 9),
                              Text(
                                'Cars  •  Bikes  •  Scooters',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.primarySoft.withValues(
                                    alpha: 0.88,
                                  ),
                                  fontSize: 12,
                                  letterSpacing: 1.1,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Spacer(flex: 2),
                      FadeTransition(
                        opacity: reduceMotion
                            ? const AlwaysStoppedAnimation(1)
                            : _fadeIn,
                        child: Column(
                          children: [
                            SizedBox(
                              width: 44,
                              child: Row(
                                children: List.generate(
                                  3,
                                  (index) => Expanded(
                                    child: Container(
                                      height: 3,
                                      margin: EdgeInsets.only(
                                        right: index == 2 ? 0 : 5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.surface.withValues(
                                          alpha: index == 1 ? 1 : 0.38,
                                        ),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'MADE FOR THE ROAD AHEAD',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.surface.withValues(
                                  alpha: 0.76,
                                ),
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.7,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: compact ? 8 : 18),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BrandEmblem extends StatelessWidget {
  const _BrandEmblem({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface.withValues(alpha: 0.1),
              border: Border.all(
                color: AppColors.surface.withValues(alpha: 0.24),
                width: 1.2,
              ),
            ),
          ),
          Container(
            width: size * 0.78,
            height: size * 0.78,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryDark.withValues(alpha: 0.22),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Icon(
              Icons.two_wheeler_rounded,
              color: AppColors.primary,
              size: size * 0.42,
            ),
          ),
          Positioned(
            right: size * 0.03,
            bottom: size * 0.08,
            child: Container(
              width: size * 0.34,
              height: size * 0.34,
              decoration: BoxDecoration(
                color: AppColors.primaryDark,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primaryLight, width: 3),
              ),
              child: Icon(
                Icons.directions_car_rounded,
                color: AppColors.surface,
                size: size * 0.18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.diameter});

  final double diameter;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              AppColors.surface.withValues(alpha: 0.12),
              AppColors.surface.withValues(alpha: 0),
            ],
          ),
        ),
      ),
    );
  }
}
