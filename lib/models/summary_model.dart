class EmailSummary {
  final String id;
  final String emailId;
  final String summary;
  final List<String> keyPoints;
  final String sentiment; // positive, negative, neutral
  final DateTime generatedAt;
  final int wordCount;
  final int originalWordCount;
  final double compressionRatio;
  final List<String> tags;
  final Map<String, dynamic>? metadata;
  final String? actionItems;
  final int readingTimeMinutes;

  EmailSummary({
    required this.id,
    required this.emailId,
    required this.summary,
    required this.keyPoints,
    required this.sentiment,
    required this.generatedAt,
    required this.wordCount,
    required this.originalWordCount,
    this.compressionRatio = 0.0,
    this.tags = const [],
    this.metadata,
    this.actionItems,
    this.readingTimeMinutes = 1,
  });

  // Create EmailSummary from JSON
  factory EmailSummary.fromJson(Map<String, dynamic> json) {
    return EmailSummary(
      id: json['id'] as String,
      emailId: json['emailId'] as String,
      summary: json['summary'] as String,
      keyPoints: (json['keyPoints'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
          [],
      sentiment: json['sentiment'] as String? ?? 'neutral',
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      wordCount: json['wordCount'] as int,
      originalWordCount: json['originalWordCount'] as int,
      compressionRatio: (json['compressionRatio'] as num?)?.toDouble() ?? 0.0,
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
          [],
      metadata: json['metadata'] as Map<String, dynamic>?,
      actionItems: json['actionItems'] as String?,
      readingTimeMinutes: json['readingTimeMinutes'] as int? ?? 1,
    );
  }

  // Convert EmailSummary to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'emailId': emailId,
      'summary': summary,
      'keyPoints': keyPoints,
      'sentiment': sentiment,
      'generatedAt': generatedAt.toIso8601String(),
      'wordCount': wordCount,
      'originalWordCount': originalWordCount,
      'compressionRatio': compressionRatio,
      'tags': tags,
      'metadata': metadata,
      'actionItems': actionItems,
      'readingTimeMinutes': readingTimeMinutes,
    };
  }

  // Create a copy with updated fields
  EmailSummary copyWith({
    String? id,
    String? emailId,
    String? summary,
    List<String>? keyPoints,
    String? sentiment,
    DateTime? generatedAt,
    int? wordCount,
    int? originalWordCount,
    double? compressionRatio,
    List<String>? tags,
    Map<String, dynamic>? metadata,
    String? actionItems,
    int? readingTimeMinutes,
  }) {
    return EmailSummary(
      id: id ?? this.id,
      emailId: emailId ?? this.emailId,
      summary: summary ?? this.summary,
      keyPoints: keyPoints ?? this.keyPoints,
      sentiment: sentiment ?? this.sentiment,
      generatedAt: generatedAt ?? this.generatedAt,
      wordCount: wordCount ?? this.wordCount,
      originalWordCount: originalWordCount ?? this.originalWordCount,
      compressionRatio: compressionRatio ?? this.compressionRatio,
      tags: tags ?? this.tags,
      metadata: metadata ?? this.metadata,
      actionItems: actionItems ?? this.actionItems,
      readingTimeMinutes: readingTimeMinutes ?? this.readingTimeMinutes,
    );
  }

  // Get sentiment emoji
  String get sentimentEmoji {
    switch (sentiment.toLowerCase()) {
      case 'positive':
        return '😊';
      case 'negative':
        return '😟';
      case 'neutral':
        return '😐';
      case 'urgent':
        return '⚠️';
      default:
        return '📧';
    }
  }

  // Get compression percentage
  String get compressionPercentage {
    if (originalWordCount == 0) return '0%';
    final percentage = (compressionRatio * 100).toStringAsFixed(0);
    return '$percentage%';
  }

  // Check if summary is recent (within last 24 hours)
  bool get isRecent {
    final now = DateTime.now();
    final difference = now.difference(generatedAt);
    return difference.inHours < 24;
  }

  // Get time saved in minutes (assuming 200 words per minute reading speed)
  int get timeSavedMinutes {
    const wordsPerMinute = 200;
    final originalReadTime = (originalWordCount / wordsPerMinute).ceil();
    final summaryReadTime = (wordCount / wordsPerMinute).ceil();
    return originalReadTime - summaryReadTime;
  }

  @override
  String toString() {
    return 'EmailSummary(id: $id, emailId: $emailId, sentiment: $sentiment, wordCount: $wordCount)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is EmailSummary && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Summary Length Enum
enum SummaryLength {
  brief, // ~50 words
  medium, // ~100 words
  detailed, // ~200 words
}

// Extension for SummaryLength
extension SummaryLengthExtension on SummaryLength {
  String get displayName {
    switch (this) {
      case SummaryLength.brief:
        return 'Brief';
      case SummaryLength.medium:
        return 'Medium';
      case SummaryLength.detailed:
        return 'Detailed';
    }
  }

  int get targetWordCount {
    switch (this) {
      case SummaryLength.brief:
        return 50;
      case SummaryLength.medium:
        return 100;
      case SummaryLength.detailed:
        return 200;
    }
  }
}

// Sentiment Enum
enum SentimentType {
  positive,
  negative,
  neutral,
  urgent,
  mixed,
}

extension SentimentTypeExtension on SentimentType {
  String get displayName {
    switch (this) {
      case SentimentType.positive:
        return 'Positive';
      case SentimentType.negative:
        return 'Negative';
      case SentimentType.neutral:
        return 'Neutral';
      case SentimentType.urgent:
        return 'Urgent';
      case SentimentType.mixed:
        return 'Mixed';
    }
  }

  String get emoji {
    switch (this) {
      case SentimentType.positive:
        return '😊';
      case SentimentType.negative:
        return '😟';
      case SentimentType.neutral:
        return '😐';
      case SentimentType.urgent:
        return '⚠️';
      case SentimentType.mixed:
        return '🤔';
    }
  }
}
