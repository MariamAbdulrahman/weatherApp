// lib/shared/widgets/animated_background.dart

import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Renders an animated gradient background that reflects the weather condition.
class AnimatedWeatherBackground extends StatefulWidget {
  const AnimatedWeatherBackground({
    super.key,
    required this.gradient,
    required this.child,
  });

  final LinearGradient gradient;
  final Widget child;

  @override
  State<AnimatedWeatherBackground> createState() =>
      _AnimatedWeatherBackgroundState();
}

class _AnimatedWeatherBackgroundState extends State<AnimatedWeatherBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late LinearGradient _currentGradient;

  @override
  void initState() {
    super.initState();
    _currentGradient = widget.gradient;
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void didUpdateWidget(AnimatedWeatherBackground old) {
    super.didUpdateWidget(old);
    if (old.gradient != widget.gradient) {
      _currentGradient = widget.gradient;
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(gradient: _currentGradient),
      child: widget.child,
    );
  }
}

/// Floating orb decorations in the background
class BackgroundOrbs extends StatefulWidget {
  const BackgroundOrbs({super.key});

  @override
  State<BackgroundOrbs> createState() => _BackgroundOrbsState();
}

class _BackgroundOrbsState extends State<BackgroundOrbs>
    with TickerProviderStateMixin {
  late final AnimationController _orbCtrl;
  late final Animation<double> _orbAnim;

  @override
  void initState() {
    super.initState();
    _orbCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
    _orbAnim = CurvedAnimation(parent: _orbCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _orbCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return AnimatedBuilder(
      animation: _orbAnim,
      builder: (_, __) => Stack(
        children: [
          // Top-left large orb
          Positioned(
            left: -60 + (_orbAnim.value * 20),
            top: -60 + (_orbAnim.value * 30),
            child: _Orb(
              size: size.width * 0.7,
              color: AppColors.accentCyan.withOpacity(0.06),
            ),
          ),
          // Bottom-right orb
          Positioned(
            right: -80,
            bottom: 80 + (_orbAnim.value * 40),
            child: _Orb(
              size: size.width * 0.6,
              color: AppColors.accentPurple.withOpacity(0.05),
            ),
          ),
          // Small accent orb
          Positioned(
            right: size.width * 0.2,
            top: size.height * 0.3 - (_orbAnim.value * 20),
            child: _Orb(
              size: size.width * 0.25,
              color: AppColors.accentBlue.withOpacity(0.07),
            ),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
