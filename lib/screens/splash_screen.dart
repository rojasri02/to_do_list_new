
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main_navigation_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> fadeAnimation;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Color(0xFFFFE5D5),
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    fadeAnimation = CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    );

    scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeOutBack,
      ),
    );

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) =>
            const MainNavigationScreen(),
          ),
        );
      }
    });

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE5D5),

      body: Stack(
        fit: StackFit.expand,
        children: [

          // Splash Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_illustration.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,

              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFFFFE5D5),
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.image_not_supported_rounded,
                          size: 55,
                          color: Color(0xFF593B2C),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Splash image not found!',
                          style: TextStyle(
                            color: Color(0xFF593B2C),
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Check assets/images/splash_illustration.png',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF593B2C),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Animated Image Effect
          Positioned.fill(
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, child) {
                return FadeTransition(
                  opacity: fadeAnimation,
                  child: Transform.scale(
                    scale: scaleAnimation.value,
                    child: const SizedBox.expand(),
                  ),
                );
              },
            ),
          ),

          // Bottom Loading Section
          Positioned(
            left: 22,
            right: 22,
            bottom: 35,
            child: SafeArea(
              top: false,
              child: AnimatedBuilder(
                animation: controller,
                builder: (context, child) {
                  final progress =
                      controller.value;

                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),

                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF5E9)
                          .withValues(alpha: 0.95),
                      borderRadius:
                      BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF593B2C)
                              .withValues(alpha: 0.12),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        Text(
                          'Getting Ready... ${(progress * 100).toInt()}%',
                          style: const TextStyle(
                            color: Color(0xFF593B2C),
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 11),

                        ClipRRect(
                          borderRadius:
                          BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 11,
                            backgroundColor: Colors.white,
                            valueColor:
                            const AlwaysStoppedAnimation<Color>(
                              Color(0xFF9BBE54),
                            ),
                          ),
                        ),

                        const SizedBox(height: 7),

                        const Text(
                          'Your little daily planner is ready!',
                          style: TextStyle(
                            color: Color(0xFF8B6A58),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
