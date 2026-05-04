// lib/features/weather/presentation/screens/weather_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/failure.dart';
import '../../../../shared/widgets/animated_background.dart';
import '../../../../shared/widgets/error_widget.dart' as ew;
import '../providers/weather_providers.dart';
import '../widgets/empty_search_state.dart';
import '../widgets/temperature_hero.dart';
import '../widgets/weather_search_bar.dart';
import '../widgets/weather_stats_grid.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherNotifierProvider);
    final isDark = ref.watch(themeModeProvider);

    return Scaffold(
      body: AnimatedWeatherBackground(
        gradient: isDark ? AppColors.darkBgGradient : AppColors.clearSkyGradient,
        child: Stack(
          children: [
            const BackgroundOrbs(),
            SafeArea(
              child: Column(
                children: [
                  const _AppHeader(),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: WeatherSearchBar(),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: weatherAsync.when(
                      data: (result) {
                        if (result == null) return const EmptySearchState();

                        if (result.failure != null) {
                          return ew.WeatherErrorWidget(
                            message: _failureMessage(result.failure!),
                            onRetry: () {
                              final q = ref.read(searchQueryProvider);
                              if (q.isNotEmpty) {
                                ref
                                    .read(weatherNotifierProvider.notifier)
                                    .fetchWeather(q);
                              }
                            },
                          );
                        }

                        return _WeatherContent(weather: result.data!);
                      },
                      loading: () => const _LoadingState(),
                      error: (e, _) =>
                          ew.WeatherErrorWidget(message: e.toString()),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _failureMessage(Failure f) {
    if (f is NotFoundFailure) return AppStrings.errorNotFound;
    if (f is NetworkFailure)  return AppStrings.errorNetwork;
    if (f is TimeoutFailure)  return AppStrings.errorTimeout;
    return AppStrings.errorGeneral;
  }
}

class _AppHeader extends ConsumerWidget {
  const _AppHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = ref.watch(themeModeProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 20, 0),
      child: Row(
        children: [
          Text(
            AppStrings.appName,
            style: theme.textTheme.displaySmall?.copyWith(
              fontSize: 28,
              foreground: Paint()
                ..shader = const LinearGradient(
                  colors: [AppColors.textPrimary, AppColors.accentCyan],
                ).createShader(
                  const Rect.fromLTWH(0, 0, 80, 30),
                ),
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => ref.read(themeModeProvider.notifier).state = !isDark,
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                color: AppColors.accentCyan,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  const _WeatherContent({required this.weather});
  final weather;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: TemperatureHero(weather: weather),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverToBoxAdapter(
            child: WeatherStatsGrid(weather: weather),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              AppStrings.poweredBy,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white24,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

class _LoadingState extends StatefulWidget {
  const _LoadingState();

  @override
  State<_LoadingState> createState() => _LoadingStateState();
}

class _LoadingStateState extends State<_LoadingState>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulse = Tween(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _pulse,
        builder: (_, __) => Opacity(
          opacity: _pulse.value,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_download_rounded,
                  color: AppColors.accentCyan, size: 48),
              const SizedBox(height: 16),
              Text(
                AppStrings.loading,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
