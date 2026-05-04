// lib/core/constants/app_strings.dart
// ─────────────────────────────────────────
// جميع النصوص مركزية هنا — عربي فقط.
// لا تكتب نصاً مباشرةً داخل أي Widget.
// ─────────────────────────────────────────

class AppStrings {
  AppStrings._();

  // ── التطبيق ───────────────────────────────
  static const String appName       = 'هواء';
  static const String appTagline    = 'سماؤك بين يديك';

  // ── البحث ────────────────────────────────
  static const String searchHint         = 'ابحث عن مدينة…';
  static const String searchButton       = 'بحث';
  static const String searchEmpty        = 'ابدأ بالبحث عن مدينة';
  static const String searchEmptySubtitle =
      'اكتب اسم أي مدينة في العالم للحصول على بيانات الطقس الآن';

  // ── تسميات الطقس ─────────────────────────
  static const String humidity   = 'الرطوبة';
  static const String visibility = 'الرؤية';
  static const String feelsLike  = 'يبدو كـ';
  static const String wind       = 'الرياح';
  static const String pressure   = 'الضغط';
  static const String sunrise    = 'الشروق';
  static const String sunset     = 'الغروب';

  // ── الوحدات ──────────────────────────────
  static const String celsiusUnit = '°م';
  static const String percentUnit = '%';
  static const String kmUnit      = 'كم';
  static const String kmhUnit     = 'كم/س';
  static const String hpaUnit     = 'هكتوباسكال';

  // ── التوقعات ─────────────────────────────
  static const String weeklyForecast = 'توقعات ٧ أيام';
  static const String today          = 'اليوم';
  static const String tomorrow       = 'غداً';

  // ── رسائل الخطأ ──────────────────────────
  static const String errorGeneral =
      'حدث خطأ ما، يُرجى المحاولة مجدداً';
  static const String errorNetwork =
      'لا يوجد اتصال بالإنترنت. تحقق من شبكتك.';
  static const String errorNotFound =
      'المدينة غير موجودة. جرّب اسماً مختلفاً.';
  static const String errorTimeout =
      'انتهت مهلة الاتصال. حاول مرة أخرى.';
  static const String retryButton = 'إعادة المحاولة';

  // ── حالات الطقس ──────────────────────────
  static const String conditionClear         = 'سماء صافية';
  static const String conditionCloudy        = 'غائم';
  static const String conditionPartlyCloudy  = 'غائم جزئياً';
  static const String conditionRainy         = 'ممطر';
  static const String conditionSnowy         = 'ثلجي';
  static const String conditionThunderstorm  = 'عاصفة رعدية';
  static const String conditionFoggy         = 'ضبابي';
  static const String conditionDrizzle       = 'رذاذ خفيف';
  static const String conditionMist          = 'ضباب خفيف';

  // ── مستويات الرطوبة ───────────────────────
  static const String humidityVeryDry     = 'جاف جداً';
  static const String humidityComfortable = 'مريح';
  static const String humidityHumid       = 'رطب';
  static const String humidityVeryHumid   = 'رطب جداً';

  // ── مستويات الرؤية ────────────────────────
  static const String visibilityExcellent = 'ممتازة';
  static const String visibilityGood      = 'جيدة';
  static const String visibilityModerate  = 'متوسطة';
  static const String visibilityPoor      = 'ضعيفة';

  // ── اتجاهات الرياح ───────────────────────
  static const List<String> windDirections = [
    'ش', 'ش.ش.ش', 'ش.ش', 'ج.ش.ش',
    'ج', 'ج.ج.غ', 'غ', 'ش.غ',
  ];

  // ── الضغط ────────────────────────────────
  static const String pressureHigh = 'مرتفع';
  static const String pressureLow  = 'منخفض';

  // ── حرارة عظمى / صغرى ────────────────────
  static const String highTemp = 'ع';
  static const String lowTemp  = 'ص';

  // ── مدن مقترحة (الحالة الفارغة) ──────────
  static const List<String> suggestedCities = [
    'الرياض', 'دبي', 'القاهرة', 'بيروت', 'عمّان',
  ];

  // ── إمكانية الوصول ───────────────────────
  static const String searchFieldLabel   = 'حقل البحث عن مدينة';
  static const String temperatureLabel   = 'درجة الحرارة الحالية';
  static const String weatherIconLabel   = 'أيقونة حالة الطقس';

  // ── متفرقات ──────────────────────────────
  static const String lastUpdated = 'آخر تحديث';
  static const String loading     = 'جارٍ جلب بيانات الطقس…';
  static const String poweredBy   = 'مدعوم من OpenWeatherMap';
}
