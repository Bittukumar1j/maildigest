import 'package:flutter/material.dart';

class AppThemeColors {
  // Private constructor to prevent instantiation
  AppThemeColors._();

  // ===== PRIMARY COLORS =====
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryDark = Color(0xFF8B5CF6); // Purple (for dark mode)
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDarker = Color(0xFF4F46E5);

  // ===== SECONDARY COLORS =====
  static const Color secondary = Color(0xFF8B5CF6); // Purple
  static const Color secondaryDark = Color(0xFF6366F1); // Indigo (for dark mode)
  static const Color secondaryLight = Color(0xFFA78BFA);
  static const Color secondaryDarker = Color(0xFF7C3AED);

  // ===== BACKGROUND COLORS (LIGHT) =====
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF8FAFC);

  // ===== BACKGROUND COLORS (DARK) =====
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color surfaceVariantDark = Color(0xFF334155);

  // ===== TEXT COLORS (LIGHT) =====
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textLight = Color(0xFF94A3B8);
  static const Color textDisabled = Color(0xFFCBD5E1);

  // ===== TEXT COLORS (DARK) =====
  static const Color textDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFFCBD5E1);
  static const Color textLightDark = Color(0xFF94A3B8);

  // ===== STATUS COLORS =====
  static const Color success = Color(0xFF10B981);
  static const Color successDark = Color(0xFF34D399);
  static const Color error = Color(0xFFEF4444);
  static const Color errorDark = Color(0xFFF87171);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningDark = Color(0xFFFBBF24);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoDark = Color(0xFF60A5FA);

  // ===== BORDER COLORS =====
  static const Color border = Color(0xFFE2E8F0);
  static const Color borderDark = Color(0xFF334155);
  static const Color borderLight = Color(0xFFF1F5F9);

  // ===== LABEL COLORS =====
  static const Color labelWork = Color(0xFF3B82F6);
  static const Color labelPersonal = Color(0xFF10B981);
  static const Color labelImportant = Color(0xFFEF4444);
  static const Color labelUrgent = Color(0xFFF59E0B);
  static const Color labelArchived = Color(0xFF64748B);
  static const Color labelNewsletter = Color(0xFF8B5CF6);
  static const Color labelFinance = Color(0xFF06B6D4);
  static const Color labelProduct = Color(0xFFEC4899);

  // ===== GRADIENT COLORS =====
  static const List<Color> primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> secondaryGradient = [
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
  ];

  static const List<Color> successGradient = [
    Color(0xFF10B981),
    Color(0xFF059669),
  ];

  static const List<Color> errorGradient = [
    Color(0xFFEF4444),
    Color(0xFFDC2626),
  ];

  // ===== SHADOW COLORS =====
  static Color shadowLight = Colors.black.withOpacity(0.05);
  static Color shadowMedium = Colors.black.withOpacity(0.1);
  static Color shadowDark = Colors.black.withOpacity(0.2);

  // ===== OVERLAY COLORS =====
  static Color overlayLight = Colors.black.withOpacity(0.4);
  static Color overlayDark = Colors.black.withOpacity(0.6);

  // ===== SENTIMENT COLORS =====
  static const Color sentimentPositive = Color(0xFF10B981);
  static const Color sentimentNegative = Color(0xFFEF4444);
  static const Color sentimentNeutral = Color(0xFF64748B);
  static const Color sentimentUrgent = Color(0xFFF59E0B);

  // ===== PRIORITY COLORS =====
  static const Color priorityLow = Color(0xFF64748B);
  static const Color priorityNormal = Color(0xFF3B82F6);
  static const Color priorityHigh = Color(0xFFEF4444);

  // Helper method to get label color by name
  static Color getLabelColor(String label) {
    switch (label.toLowerCase()) {
      case 'work':
        return labelWork;
      case 'personal':
        return labelPersonal;
      case 'important':
        return labelImportant;
      case 'urgent':
        return labelUrgent;
      case 'archived':
        return labelArchived;
      case 'newsletter':
        return labelNewsletter;
      case 'finance':
        return labelFinance;
      case 'product':
        return labelProduct;
      default:
        return primary;
    }
  }

  // Helper method to get sentiment color
  static Color getSentimentColor(String sentiment) {
    switch (sentiment.toLowerCase()) {
      case 'positive':
        return sentimentPositive;
      case 'negative':
        return sentimentNegative;
      case 'urgent':
        return sentimentUrgent;
      case 'neutral':
      default:
        return sentimentNeutral;
    }
  }

  // Helper method to get priority color
  static Color getPriorityColor(int priority) {
    switch (priority) {
      case 1:
        return priorityLow;
      case 3:
        return priorityHigh;
      case 2:
      default:
        return priorityNormal;
    }
  }
}
