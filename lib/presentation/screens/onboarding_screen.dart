import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/pika_colors.dart';
import 'home_dashboard.dart';
import 'main_layout.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF6E7), // User's requested warm cream
      body: Stack(
        children: [
          // Background Abstract Shapes (The Beach/Sea Journey)
          _buildBackgroundAnimation(),

          // The Path (Continuous element)
          _buildContinuousPath(),

          // Branding Logo at Top
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/images/logo/pika_branding_name.png',
                height: 30,
                errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
              ),
            ),
          ).animate().fadeIn(duration: 1.seconds),

          // Content Pages
          PageView(
            controller: _pageController,
            children: [
              _buildPage(
                title: "Welcome to Pika",
                subtitle: "Your offline AI navigation companion",
                imageAsset: 'assets/images/logo/pika_app_logo_noBG.png',
                showLogo: true,
              ),
              _buildPage(
                title: "Find your way, anywhere",
                subtitle: "Works even without internet connection",
                showLogo: false,
              ),
              _buildPage(
                title: "Smarter navigation starts here",
                subtitle: "AI-powered guidance built for real-world exploration",
                isLast: true,
                showLogo: false,
              ),
            ],
          ),

          // Bottom Controls
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: _buildBottomControls(),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundAnimation() {
    // We'll morph these shapes based on _currentPage
    return Stack(
      children: [
        // Sea/Horizon Shape
        AnimatedPositioned(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutCirc,
          top: 150 - (_currentPage * 20),
          left: -100 - (_currentPage * 50),
          child: Container(
            width: MediaQuery.of(context).size.width * 2,
            height: 600,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF1B4D3E).withOpacity(0.1 + (_currentPage * 0.05)), // Muted emerald
                  const Color(0xFFFCF6E7),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.all(Radius.elliptical(MediaQuery.of(context).size.width * 2, 800)),
            ),
          ).animate().fadeIn(duration: 2.seconds),
        ),

        // Sand Shape (Moving)
        AnimatedPositioned(
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOutExpo,
          bottom: -100 + (_currentPage * 40),
          right: -200 + (_currentPage * 100),
          child: Container(
            width: MediaQuery.of(context).size.width * 1.5,
            height: 500,
            decoration: BoxDecoration(
              color: const Color(0xFFF9E8D0).withOpacity(0.6), // Soft sand
              borderRadius: BorderRadius.all(Radius.elliptical(MediaQuery.of(context).size.width * 1.5, 400)),
            ),
          ),
        ),

        // Sunset Glow
        AnimatedOpacity(
          opacity: _currentPage / 2, // Glow increases as we progress
          duration: const Duration(milliseconds: 500),
          child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.6),
                radius: 1.0,
                colors: [
                  const Color(0xFFF9E8D0).withOpacity(0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContinuousPath() {
    return CustomPaint(
      painter: PathPainter(progress: _currentPage),
      child: Container(),
    );
  }

  Widget _buildPage({
    required String title,
    required String subtitle,
    bool isLast = false,
    String? imageAsset,
    bool showLogo = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          if (showLogo && imageAsset != null)
             Image.asset(
              imageAsset,
              height: 140,
              errorBuilder: (context, error, stackTrace) => Image.asset('assets/images/logo/pika_app_logo_noBG.png', height: 120),
            ).animate().fadeIn(duration: 1.seconds).scale(delay: 200.ms),
          
          const Spacer(flex: 1),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0A3D2E), // Deep forest green
              letterSpacing: -0.5,
            ),
          ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1, end: 0),
          const SizedBox(height: 16),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              color: const Color(0xFF0A3D2E).withOpacity(0.6),
              fontWeight: FontWeight.w400,
            ),
          ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2, end: 0),
          const Spacer(flex: 3),
          if (isLast)
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                   Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => MainLayout()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0A3D2E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 0,
                ),
                child: const Text(
                  "Get Started",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().fadeIn(delay: 800.ms).scale(),
        ],
      ),
    );
  }

  Widget _buildBottomControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        double active = (1 - (index - _currentPage).abs()).clamp(0, 1);
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 8 + (active * 24),
          height: 8,
          decoration: BoxDecoration(
            color: const Color(0xFF0A3D2E).withOpacity(0.1 + (active * 0.9)),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class PathPainter extends CustomPainter {
  final double progress;

  PathPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0A3D2E).withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    final path = Path();
    path.moveTo(size.width / 2, size.height);
    
    // The path curves and extends as we scroll
    double verticalEnd = size.height * (0.8 - (progress * 0.1));
    double curveIntensity = progress * 40;
    
    path.quadraticBezierTo(
      size.width / 2 + curveIntensity, 
      size.height * 0.9, 
      size.width / 2, 
      verticalEnd,
    );

    canvas.drawPath(path, paint);

    // Draw a small arrowhead/indicator on the path
    final headPaint = Paint()
      ..color = const Color(0xFF0A3D2E).withOpacity(0.3)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(size.width / 2, verticalEnd), 4.0, headPaint);
  }

  @override
  bool shouldRepaint(covariant PathPainter oldDelegate) => oldDelegate.progress != progress;
}
