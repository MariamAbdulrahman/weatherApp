// lib/features/weather/presentation/widgets/weather_stats_grid.dart

import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/weather_utils.dart';
import '../../../../shared/widgets/glass_card.dart';
import '../../domain/entities/weather_entity.dart';

class WeatherStatsGrid extends StatelessWidget {
  const WeatherStatsGrid({super.key, required this.weather});

  final WeatherEntity weather;

  @override
  Widget build(BuildContext context) {
    final stats = [
      _StatItem(
        icon: Icons.water_drop_rounded,
        label: AppStrings.humidity,
        value: '${weather.humidity}${AppStrings.percentUnit}',
        color: AppColors.accentCyan,
        subtitle: WeatherUtils.humidityLabel(weather.humidity),
      ),
      _StatItem(
        icon: Icons.visibility_rounded,
        label: AppStrings.visibility,
        value: WeatherUtils.formatVisibility(weather.visibility),
        color: AppColors.accentPurple,
        subtitle: WeatherUtils.visibilityLabel(weather.visibility),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.3,
      ),
      itemCount: stats.length,
      itemBuilder: (_, i) => _StatCard(item: stats[i]),
    );
  }
}

class _StatItem {
  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.subtitle,
  });
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final String subtitle;
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.item});
  final _StatItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: item.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.icon, color: item.color, size: 16),
              ),
              const Spacer(),
              Text(
                item.subtitle,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: item.color,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            item.value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(item.label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
