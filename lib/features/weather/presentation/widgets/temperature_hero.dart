// lib/features/weather/presentation/widgets/temperature_hero.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/weather_utils.dart';
import '../../domain/entities/weather_entity.dart';

class TemperatureHero extends StatelessWidget {
  const TemperatureHero({super.key, required this.weather});

  final WeatherEntity weather;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on_rounded,
                color: AppColors.accentCyan, size: 18),
            const SizedBox(width: 6),
            Text(
              weather.cityName,
              style: theme.textTheme.headlineMedium,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          weather.conditionText,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: AppColors.accentCyan,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: 100,
          height: 100,
          child: weather.conditionIcon.isNotEmpty
              ? Image.network(
                  weather.conditionIcon,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(Icons.cloud, size: 64, color: Colors.white),
                )
              : const Icon(Icons.cloud, size: 64, color: Colors.white),
        ),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: weather.temperature),
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutCubic,
          builder: (_, val, __) => Text(
            WeatherUtils.formatTemp(val),
            style: theme.textTheme.displayLarge?.copyWith(
              fontSize: size.width * 0.27,
              foreground: Paint()
                ..shader = const LinearGradient(
                  colors: [AppColors.textPrimary, AppColors.accentCyan],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(
                  Rect.fromLTWH(0, 0, size.width * 0.4, 120),
                ),
            ),
          ),
        ),
      ],
    );
  }
}
