class User {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final UserPreferences preferences;
  final List<EmailAccount> emailAccounts;
  final UserStats stats;
  final bool isPremium;
  final DateTime? premiumExpiryDate;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.createdAt,
    this.lastLoginAt,
    required this.preferences,
    this.emailAccounts = const [],
    required this.stats,
    this.isPremium = false,
    this.premiumExpiryDate,
  });

  // Create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      photoUrl: json['photoUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLoginAt: json['lastLoginAt'] != null
          ? DateTime.parse(json['lastLoginAt'] as String)
          : null,
      preferences: UserPreferences.fromJson(
          json['preferences'] as Map<String, dynamic>),
      emailAccounts: (json['emailAccounts'] as List<dynamic>?)
          ?.map((e) => EmailAccount.fromJson(e as Map<String, dynamic>))
          .toList() ??
          [],
      stats: UserStats.fromJson(json['stats'] as Map<String, dynamic>),
      isPremium: json['isPremium'] as bool? ?? false,
      premiumExpiryDate: json['premiumExpiryDate'] != null
          ? DateTime.parse(json['premiumExpiryDate'] as String)
          : null,
    );
  }

  // Convert User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt?.toIso8601String(),
      'preferences': preferences.toJson(),
      'emailAccounts': emailAccounts.map((e) => e.toJson()).toList(),
      'stats': stats.toJson(),
      'isPremium': isPremium,
      'premiumExpiryDate': premiumExpiryDate?.toIso8601String(),
    };
  }

  // Create a copy with updated fields
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? photoUrl,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    UserPreferences? preferences,
    List<EmailAccount>? emailAccounts,
    UserStats? stats,
    bool? isPremium,
    DateTime? premiumExpiryDate,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      preferences: preferences ?? this.preferences,
      emailAccounts: emailAccounts ?? this.emailAccounts,
      stats: stats ?? this.stats,
      isPremium: isPremium ?? this.isPremium,
      premiumExpiryDate: premiumExpiryDate ?? this.premiumExpiryDate,
    );
  }

  // Get user initials
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }

  @override
  String toString() => 'User(id: $id, name: $name, email: $email)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// User Preferences Model
class UserPreferences {
  final bool darkMode;
  final bool autoGenerateSummaries;
  final String summaryLength; // brief, medium, detailed
  final bool notificationsEnabled;
  final bool summaryNotifications;
  final String language;
  final bool compactView;
  final int emailsPerPage;

  UserPreferences({
    this.darkMode = false,
    this.autoGenerateSummaries = true,
    this.summaryLength = 'medium',
    this.notificationsEnabled = true,
    this.summaryNotifications = false,
    this.language = 'en',
    this.compactView = false,
    this.emailsPerPage = 20,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) {
    return UserPreferences(
      darkMode: json['darkMode'] as bool? ?? false,
      autoGenerateSummaries: json['autoGenerateSummaries'] as bool? ?? true,
      summaryLength: json['summaryLength'] as String? ?? 'medium',
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      summaryNotifications: json['summaryNotifications'] as bool? ?? false,
      language: json['language'] as String? ?? 'en',
      compactView: json['compactView'] as bool? ?? false,
      emailsPerPage: json['emailsPerPage'] as int? ?? 20,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'darkMode': darkMode,
      'autoGenerateSummaries': autoGenerateSummaries,
      'summaryLength': summaryLength,
      'notificationsEnabled': notificationsEnabled,
      'summaryNotifications': summaryNotifications,
      'language': language,
      'compactView': compactView,
      'emailsPerPage': emailsPerPage,
    };
  }

  UserPreferences copyWith({
    bool? darkMode,
    bool? autoGenerateSummaries,
    String? summaryLength,
    bool? notificationsEnabled,
    bool? summaryNotifications,
    String? language,
    bool? compactView,
    int? emailsPerPage,
  }) {
    return UserPreferences(
      darkMode: darkMode ?? this.darkMode,
      autoGenerateSummaries:
      autoGenerateSummaries ?? this.autoGenerateSummaries,
      summaryLength: summaryLength ?? this.summaryLength,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      summaryNotifications: summaryNotifications ?? this.summaryNotifications,
      language: language ?? this.language,
      compactView: compactView ?? this.compactView,
      emailsPerPage: emailsPerPage ?? this.emailsPerPage,
    );
  }
}

// Email Account Model
class EmailAccount {
  final String id;
  final String email;
  final String provider; // gmail, outlook, yahoo, etc.
  final bool isPrimary;
  final DateTime connectedAt;
  final bool isActive;

  EmailAccount({
    required this.id,
    required this.email,
    required this.provider,
    this.isPrimary = false,
    required this.connectedAt,
    this.isActive = true,
  });

  factory EmailAccount.fromJson(Map<String, dynamic> json) {
    return EmailAccount(
      id: json['id'] as String,
      email: json['email'] as String,
      provider: json['provider'] as String,
      isPrimary: json['isPrimary'] as bool? ?? false,
      connectedAt: DateTime.parse(json['connectedAt'] as String),
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'provider': provider,
      'isPrimary': isPrimary,
      'connectedAt': connectedAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  EmailAccount copyWith({
    String? id,
    String? email,
    String? provider,
    bool? isPrimary,
    DateTime? connectedAt,
    bool? isActive,
  }) {
    return EmailAccount(
      id: id ?? this.id,
      email: email ?? this.email,
      provider: provider ?? this.provider,
      isPrimary: isPrimary ?? this.isPrimary,
      connectedAt: connectedAt ?? this.connectedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

// User Stats Model
class UserStats {
  final int totalEmailsRead;
  final int totalSummariesGenerated;
  final int totalTimeSavedMinutes;
  final int emailsReadThisWeek;
  final int summariesThisWeek;
  final DateTime? lastSummaryGeneratedAt;

  UserStats({
    this.totalEmailsRead = 0,
    this.totalSummariesGenerated = 0,
    this.totalTimeSavedMinutes = 0,
    this.emailsReadThisWeek = 0,
    this.summariesThisWeek = 0,
    this.lastSummaryGeneratedAt,
  });

  factory UserStats.fromJson(Map<String, dynamic> json) {
    return UserStats(
      totalEmailsRead: json['totalEmailsRead'] as int? ?? 0,
      totalSummariesGenerated: json['totalSummariesGenerated'] as int? ?? 0,
      totalTimeSavedMinutes: json['totalTimeSavedMinutes'] as int? ?? 0,
      emailsReadThisWeek: json['emailsReadThisWeek'] as int? ?? 0,
      summariesThisWeek: json['summariesThisWeek'] as int? ?? 0,
      lastSummaryGeneratedAt: json['lastSummaryGeneratedAt'] != null
          ? DateTime.parse(json['lastSummaryGeneratedAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalEmailsRead': totalEmailsRead,
      'totalSummariesGenerated': totalSummariesGenerated,
      'totalTimeSavedMinutes': totalTimeSavedMinutes,
      'emailsReadThisWeek': emailsReadThisWeek,
      'summariesThisWeek': summariesThisWeek,
      'lastSummaryGeneratedAt': lastSummaryGeneratedAt?.toIso8601String(),
    };
  }

  UserStats copyWith({
    int? totalEmailsRead,
    int? totalSummariesGenerated,
    int? totalTimeSavedMinutes,
    int? emailsReadThisWeek,
    int? summariesThisWeek,
    DateTime? lastSummaryGeneratedAt,
  }) {
    return UserStats(
      totalEmailsRead: totalEmailsRead ?? this.totalEmailsRead,
      totalSummariesGenerated:
      totalSummariesGenerated ?? this.totalSummariesGenerated,
      totalTimeSavedMinutes:
      totalTimeSavedMinutes ?? this.totalTimeSavedMinutes,
      emailsReadThisWeek: emailsReadThisWeek ?? this.emailsReadThisWeek,
      summariesThisWeek: summariesThisWeek ?? this.summariesThisWeek,
      lastSummaryGeneratedAt:
      lastSummaryGeneratedAt ?? this.lastSummaryGeneratedAt,
    );
  }

  // Get formatted time saved
  String get formattedTimeSaved {
    if (totalTimeSavedMinutes < 60) {
      return '$totalTimeSavedMinutes mins';
    }
    final hours = (totalTimeSavedMinutes / 60).floor();
    final minutes = totalTimeSavedMinutes % 60;
    return '${hours}h ${minutes}m';
  }
}
