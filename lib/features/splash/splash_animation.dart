import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SplashAnimations {
  final AnimationController controller;

  late final Animation<double> bounce;
  late final Animation<double> scale;
  late final Animation<double> logoScale;
  late final Animation<double> logoFade;

  SplashAnimations({required TickerProvider vsync})
    : controller = AnimationController(vsync: vsync, duration: 4500.ms) {
    bounce =
        TweenSequence<double>([
          TweenSequenceItem(
            tween: Tween(
              begin: -2.0,
              end: 0.0,
            ).chain(CurveTween(curve: Curves.easeInQuad)),
            weight: 0.15,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: 0.0,
              end: -1.0,
            ).chain(CurveTween(curve: Curves.easeOutQuad)),
            weight: 0.1,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: -1.0,
              end: 0.0,
            ).chain(CurveTween(curve: Curves.easeInQuad)),
            weight: 0.12,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: 0.0,
              end: -0.5,
            ).chain(CurveTween(curve: Curves.easeOutQuad)),
            weight: 0.08,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: -0.5,
              end: 0.0,
            ).chain(CurveTween(curve: Curves.easeInQuad)),
            weight: 0.09,
          ),
          TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.0), weight: 0.06),
        ]).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
          ),
        );

    scale = Tween<double>(begin: 60.0, end: 2.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.6, 0.75, curve: Curves.easeOutQuad),
      ),
    );

    logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.75, 1.0, curve: Curves.easeOutBack),
      ),
    );

    logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: const Interval(0.75, 0.9, curve: Curves.easeIn),
      ),
    );
  }

  void dispose() => controller.dispose();
}
