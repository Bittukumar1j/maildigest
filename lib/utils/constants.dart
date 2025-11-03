import 'package:flutter/material.dart';

/// App-wide constants
class AppConstants {
  // App Info
  static const String appName = 'MailDigest';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Smart Email Summaries';
  static const String appDescription =
      'AI-powered email summarization to help you save time and stay organized';

  // API Configuration
  static const String apiBaseUrl = 'https://api.maildigest.com/v1';
  static const Duration apiTimeout = Duration(seconds: 30);

  // OpenAI Configuration (Example)
  static const String openAIModel = 'gpt-4';
  static const int openAIMaxTokens = 150;
  static const double openAITemperature = 0.7;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Email Settings
  static const int maxEmailsPerSync = 50;
  static const Duration syncInterval = Duration(minutes: 15);
  static const int maxAttachmentSize = 25 * 1024 * 1024; // 25 MB

  // Summary Settings
  static const int briefSummaryWords = 50;
  static const int mediumSummaryWords = 100;
  static const int detailedSummaryWords = 200;
  static const int wordsPerMinute = 200; // Reading speed

  // Cache Settings
  static const int maxCacheSize = 100;
  static const Duration cacheExpiry = Duration(hours: 24);

  // UI Settings
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Debounce Duration
  static const Duration searchDebounce = Duration(milliseconds: 500);
  static const Duration inputDebounce = Duration(milliseconds: 300);

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int maxNameLength = 100;
  static const int maxSubjectLength = 200;

  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String onboardingKey = 'onboarding_completed';

  // Asset Paths
  static const String logoPath = 'assets/images/logo.png';
  static const String placeholderAvatarPath = 'assets/images/placeholder_avatar.png';
  static const String emptyStatePath = 'assets/images/empty_state.png';
  static const String emailIconPath = 'assets/icons/email_icon.png';
  static const String summaryIconPath = 'assets/icons/summary_icon.png';

  // Error Messages
  static const String networkError = 'Network error. Please check your connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String unknownError = 'An unknown error occurred.';
  static const String authError = 'Authentication failed. Please login again.';
  static const String validationError = 'Please check your input and try again.';

  // Success Messages
  static const String loginSuccess = 'Login successful!';
  static const String logoutSuccess = 'Logout successful!';
  static const String emailSentSuccess = 'Email sent successfully!';
  static const String summaryGeneratedSuccess = 'Summary generated successfully!';
  static const String settingsSavedSuccess = 'Settings saved successfully!';

  // Email Labels
  static const List<String> defaultLabels = [
    'work',
    'personal',
    'important',
    'urgent',
    'archived',
    'newsletter',
    'finance',
    'product',
  ];

  // Email Priorities
  static const int lowPriority = 1;
  static const int normalPriority = 2;
  static const int highPriority = 3;

  // Sentiment Types
  static const String positivesentiment = 'positive';
  static const String negativeSentiment = 'negative';
  static const String neutralSentiment = 'neutral';
  static const String urgentSentiment = 'urgent';

  // Email Providers
  static const List<String> emailProviders = [
    'gmail',
    'outlook',
    'yahoo',
    'icloud',
    'other',
  ];

  // Languages
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'es', 'name': 'Spanish'},
    {'code': 'fr', 'name': 'French'},
    {'code': 'de', 'name': 'German'},
    {'code': 'hi', 'name': 'Hindi'},
  ];

  // URLs
  static const String privacyPolicyUrl = 'https://maildigest.com/privacy';
  static const String termsOfServiceUrl = 'https://maildigest.com/terms';
  static const String supportUrl = 'https://maildigest.com/support';
  static const String websiteUrl = 'https://maildigest.com';

  // Social Media
  static const String twitterUrl = 'https://twitter.com/maildigest';
  static const String facebookUrl = 'https://facebook.com/maildigest';
  static const String linkedinUrl = 'https://linkedin.com/company/maildigest';

  // Regular Expressions
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp urlRegex = RegExp(
    r'https?://(?:www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&/=]*)',
  );
  static final RegExp phoneRegex = RegExp(
    r'^\+?[1-9]\d{1,14}$',
  );

  // Premium Features
  static const int freeSummariesPerDay = 10;
  static const int premiumSummariesPerDay = -1; // Unlimited
  static const double premiumPriceMonthly = 9.99;
  static const double premiumPriceYearly = 99.99;

  // Notification Types
  static const String newEmailNotification = 'new_email';
  static const String summaryReadyNotification = 'summary_ready';
  static const String systemNotification = 'system';

  // Private constructor to prevent instantiation
  AppConstants._();
}

/// Color Constants
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFF818CF8);

  // Secondary Colors
  static const Color secondary = Color(0xFF8B5CF6);
  static const Color secondaryDark = Color(0xFF7C3AED);
  static const Color secondaryLight = Color(0xFFA78BFA);

  // Background Colors
  static const Color background = Color(0xFFF5F7FA);
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E293B);

  // Text Colors
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textLight = Color(0xFF94A3B8);
  static const Color textDark = Color(0xFFF1F5F9);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  // Border Colors
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderDark = Color(0xFF334155);

  // Label Colors
  static const Color labelWork = Color(0xFF3B82F6);
  static const Color labelPersonal = Color(0xFF10B981);
  static const Color labelImportant = Color(0xFFEF4444);
  static const Color labelUrgent = Color(0xFFF59E0B);
  static const Color labelArchived = Color(0xFF64748B);
  static const Color labelNewsletter = Color(0xFF8B5CF6);
  static const Color labelFinance = Color(0xFF06B6D4);
  static const Color labelProduct = Color(0xFFEC4899);

  // Gradient Colors
  static const List<Color> primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
  ];

  // Private constructor
  AppColors._();
}

/// Text Style Constants
class AppTextStyles {
  // Headings
  static const TextStyle h1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  static const TextStyle h4 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle h5 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle h6 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  // Body Text
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    height: 1.4,
  );

  // Labels
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
  );

  // Caption
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // Button Text
  static const TextStyle button = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.5,
  );

  // Private constructor
  AppTextStyles._();
}

/// Border Radius Constants
class AppBorderRadius {
  static const double small = 8.0;
  static const double medium = 12.0;
  static const double large = 16.0;
  static const double extraLarge = 24.0;
  static const double circular = 999.0;

  static BorderRadius get smallRadius => BorderRadius.circular(small);
  static BorderRadius get mediumRadius => BorderRadius.circular(medium);
  static BorderRadius get largeRadius => BorderRadius.circular(large);
  static BorderRadius get extraLargeRadius => BorderRadius.circular(extraLarge);
  static BorderRadius get circularRadius => BorderRadius.circular(circular);

  // Private constructor
  AppBorderRadius._();
}

/// Spacing Constants
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Private constructor
  AppSpacing._();
}
