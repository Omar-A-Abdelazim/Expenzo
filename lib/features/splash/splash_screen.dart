import 'package:expenzo/core/constant.dart';
import 'package:flutter/material.dart';
import '../onboarding/onboarding_screen.dart';
import 'splash_animation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late SplashAnimations animations;

  @override
  void initState() {
    super.initState();
    animations = SplashAnimations(vsync: this);
    animations.controller.forward();

    animations.controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Onboarding()),
        );
      }
    });
  }

  @override
  void dispose() {
    animations.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConstants().init(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: animations.controller,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                if (animations.controller.value <= 0.75)
                  Transform.translate(
                    offset: Offset(0, animations.bounce.value * 100),
                    child: CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: animations.scale.value,
                    ),
                  ),
                if (animations.controller.value >= 0.75)
                  Opacity(
                    opacity: animations.logoFade.value,
                    child: Transform.scale(
                      scale: animations.logoScale.value,
                      child: Image.asset(
                        'assets/images/logo.png',
                        width: 120,
                        height: 120,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
