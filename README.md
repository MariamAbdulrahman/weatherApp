# 🌤️ Hawa — Weather App

A professional Flutter weather application built with Clean Architecture, Feature-First structure, and Riverpod state management.

---

## 📁 Project Structure

```
lib/
├── main.dart
│
├── core/                          # Shared across ALL features
│   ├── constants/
│   │   ├── api_constants.dart     # Base URL, API key, endpoints
│   │   └── app_strings.dart      # ⭐ ALL UI text lives here
│   ├── theme/
│   │   └── app_theme.dart        # Dark/Light themes, colors, typography
│   └── utils/
│       ├── failure.dart          # Failure types (Network, NotFound, etc.)
│       └── weather_utils.dart    # Helpers: formatTemp, gradients, etc.
│
├── shared/
│   └── widgets/                  # Components shared ACROSS features
│       ├── glass_card.dart       # Frosted glass card
│       ├── animated_background.dart  # Weather-aware bg gradient
│       └── error_widget.dart     # Generic error display
│
└── features/
    └── weather/                  # Weather feature (feature-first)
        ├── data/
        │   ├── datasources/
        │   │   └── weather_remote_datasource.dart
        │   ├── models/
        │   │   ├── weather_model.dart    # fromJson
        │   │   └── forecast_model.dart   # fromJson
        │   └── repositories/
        │       └── weather_repository_impl.dart
        ├── domain/
        │   ├── entities/
        │   │   ├── weather_entity.dart
        │   │   └── forecast_entity.dart
        │   ├── repositories/
        │   │   └── weather_repository.dart  # abstract contract
        │   └── usecases/
        │       ├── get_current_weather_usecase.dart
        │       └── get_weekly_forecast_usecase.dart
        └── presentation/
            ├── providers/
            │   └── weather_providers.dart  # Riverpod DI + state
            ├── screens/
            │   └── weather_screen.dart
            └── widgets/             # Components within weather feature
                ├── weather_search_bar.dart
                ├── temperature_hero.dart
                ├── weather_stats_grid.dart
                ├── forecast_list.dart
                ├── sun_info_card.dart
                └── empty_search_state.dart
```

---

## 🏗️ Architecture

```
UI (Widgets)
    ↕ Riverpod Providers
Use Cases (Domain)
    ↕ Repository Interface (Domain)
Repository Implementation (Data)
    ↕ Remote Data Source (Data)
OpenWeatherMap API
```

### Layers
| Layer | Responsibility |
|-------|---------------|
| **Domain** | Business logic, entities, use cases, repository contracts |
| **Data** | API calls, JSON parsing, repository implementations |
| **Presentation** | Riverpod providers, screens, widgets |

---

## 🎯 Key Design Decisions

### Strings in one place
All UI text is in `lib/core/constants/app_strings.dart`. Never hardcode strings in widgets.

### Shared vs Feature Widgets
- `lib/shared/widgets/` → reusable across **multiple features** (GlassCard, AnimatedBackground)
- `lib/features/weather/presentation/widgets/` → internal to **weather feature only**

### Riverpod State Flow
```dart
// 1. Infrastructure layer
dioProvider → weatherDataSourceProvider → weatherRepositoryProvider

// 2. Use case layer
getCurrentWeatherUseCaseProvider
getWeeklyForecastUseCaseProvider

// 3. State layer
weatherNotifierProvider → AsyncValue<WeatherResult?>
forecastNotifierProvider → AsyncValue<ForecastResult?>

// 4. Derived state
searchQueryProvider → String (last searched city)
themeModeProvider → bool (dark/light)
```

### Error Handling
Custom `Failure` sealed class hierarchy:
- `NetworkFailure` — no internet
- `NotFoundFailure` — city not found (404)
- `TimeoutFailure` — connection timeout
- `ServerFailure` — other HTTP errors
- `UnknownFailure` — catch-all

---

## 🚀 Getting Started

```bash
# Install dependencies
flutter pub get

# Run code generation (Riverpod annotations)
flutter pub run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

---

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_riverpod` | State management |
| `dio` | HTTP client |
| `google_fonts` | Syne + DM Sans typography |
| `intl` | Date formatting |

---

## 🌐 API

Uses **OpenWeatherMap** free tier:
- Current weather: `GET /data/2.5/weather?q={city}&units=metric`
- Forecast (7 days): `GET /data/2.5/forecast?q={city}&units=metric&cnt=40`

---

## ✅ Features

- [x] City search with real-time API calls
- [x] Current temperature (°C)
- [x] Weather condition (Clear, Cloudy, Rainy, etc.)
- [x] Humidity with comfort level indicator
- [x] Visibility in km
- [x] Wind speed & direction
- [x] Pressure
- [x] Feels like temperature
- [x] Sunrise & Sunset with animated arc
- [x] 7-day forecast with temp range bars
- [x] Dynamic background gradient per weather condition
- [x] Dark / Light mode toggle
- [x] Animated orb background
- [x] Empty state with city suggestions
- [x] Proper error handling with retry
- [x] Loading states with animations
