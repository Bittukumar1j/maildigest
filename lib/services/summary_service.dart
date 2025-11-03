import 'dart:async';
import 'dart:math';
import '../models/summary_model.dart';
import 'api_service.dart';

class SummaryService {
  // Singleton pattern
  static final SummaryService _instance = SummaryService._internal();
  factory SummaryService() => _instance;
  SummaryService._internal();

  final ApiService _apiService = ApiService();
  final Map<String, EmailSummary> _summaryCache = {};

  // Generate summary for email
  Future<EmailSummary> generateSummary(
      String emailId,
      String emailBody, {
        SummaryLength length = SummaryLength.medium,
      }) async {
    // Check cache first
    if (_summaryCache.containsKey(emailId)) {
      return _summaryCache[emailId]!;
    }

    // Simulate API call delay
    await Future.delayed(Duration(seconds: 2));

    // In production, you would call your AI API here:
    // final response = await _apiService.post('summaries/generate', {
    //   'emailId': emailId,
    //   'content': emailBody,
    //   'length': length.name,
    // });

    // For now, generate a mock summary
    final summary = _generateMockSummary(emailId, emailBody, length);

    // Cache the summary
    _summaryCache[emailId] = summary;

    return summary;
  }

  // Generate summary using OpenAI (example implementation)
  Future<EmailSummary> generateSummaryWithOpenAI(
      String emailId,
      String emailBody,
      String apiKey,
      ) async {
    try {
      // This is a placeholder for actual OpenAI integration
      // You would use the openai_api package or http package to call OpenAI

      final response = await _apiService.post('summaries/openai', {
        'emailId': emailId,
        'content': emailBody,
        'apiKey': apiKey,
        'model': 'gpt-4',
        'maxTokens': 150,
      });

      return EmailSummary.fromJson(response['summary']);
    } catch (e) {
      // Fallback to mock summary if API fails
      return _generateMockSummary(emailId, emailBody, SummaryLength.medium);
    }
  }

  // Get cached summary
  EmailSummary? getCachedSummary(String emailId) {
    return _summaryCache[emailId];
  }

  // Get all cached summaries
  List<EmailSummary> getAllCachedSummaries() {
    return _summaryCache.values.toList();
  }

  // Clear summary cache
  void clearCache() {
    _summaryCache.clear();
  }

  // Remove specific summary from cache
  void removeSummary(String emailId) {
    _summaryCache.remove(emailId);
  }

  // Batch generate summaries
  Future<List<EmailSummary>> batchGenerateSummaries(
      List<Map<String, String>> emails,
      ) async {
    final summaries = <EmailSummary>[];

    for (var email in emails) {
      final summary = await generateSummary(
        email['id']!,
        email['body']!,
      );
      summaries.add(summary);
    }

    return summaries;
  }

  // Get summary statistics
  Map<String, dynamic> getSummaryStats() {
    final summaries = _summaryCache.values.toList();

    if (summaries.isEmpty) {
      return {
        'totalSummaries': 0,
        'averageWordCount': 0,
        'averageCompressionRatio': 0,
        'totalTimeSaved': 0,
      };
    }

    final totalWordCount = summaries.fold<int>(
      0,
          (sum, summary) => sum + summary.wordCount,
    );

    final totalCompressionRatio = summaries.fold<double>(
      0,
          (sum, summary) => sum + summary.compressionRatio,
    );

    final totalTimeSaved = summaries.fold<int>(
      0,
          (sum, summary) => sum + summary.timeSavedMinutes,
    );

    return {
      'totalSummaries': summaries.length,
      'averageWordCount': (totalWordCount / summaries.length).round(),
      'averageCompressionRatio': totalCompressionRatio / summaries.length,
      'totalTimeSaved': totalTimeSaved,
    };
  }

  // Mock summary generator for testing
  EmailSummary _generateMockSummary(
      String emailId,
      String emailBody,
      SummaryLength length,
      ) {
    final random = Random();
    final now = DateTime.now();

    final mockSummaries = [
      'This email discusses the Q4 financial report and requests a review meeting. The sender highlights positive numbers and asks for feedback by Friday.',
      'The sender proposes a complete website redesign project. They have prepared a detailed proposal and are requesting a call to discuss scope, timeline, and budget.',
      'Team meeting schedule has been updated. The Wednesday standup is moved to Thursday at 10 AM due to a client presentation conflict.',
      'Important security policy update requiring all employees to enable two-factor authentication immediately. Setup must be completed by end of week.',
      'Welcome message for new MailDigest users explaining AI email summarization features and providing setup tips for getting started.',
      'Payment reminder for invoice #12345 totaling 2,500. Payment was due on October 15th. Sender requests prompt payment processing.',
    ];

    final mockKeyPoints = [
      [
        'Q4 financial report shows promising results',
        'Meeting needed to discuss next steps',
        'Document review required by Friday',
      ],
      [
        'Current website design is outdated',
        'Proposal includes scope, timeline, and budget',
        'Call requested for next week',
      ],
      [
        'Wednesday standup moved to Thursday 10 AM',
        'Change due to client presentation conflict',
        'Calendar updates requested',
      ],
      [
        'Two-factor authentication now mandatory',
        'Setup deadline: end of week',
        'Instructions sent to company email',
      ],
    ];

    final sentiments = ['positive', 'neutral', 'urgent', 'negative'];

    final originalWordCount = emailBody.split(' ').length;
    final summaryWordCount = length.targetWordCount;
    final compressionRatio = 1 - (summaryWordCount / originalWordCount);

    return EmailSummary(
      id: 'summary_${emailId}_${now.millisecondsSinceEpoch}',
      emailId: emailId,
      summary: mockSummaries[random.nextInt(mockSummaries.length)],
      keyPoints: mockKeyPoints[random.nextInt(mockKeyPoints.length)],
      sentiment: sentiments[random.nextInt(sentiments.length)],
      generatedAt: now,
      wordCount: summaryWordCount,
      originalWordCount: originalWordCount,
      compressionRatio: compressionRatio,
      tags: ['auto-generated', 'ai-summary'],
      actionItems: random.nextBool()
          ? 'Review attached document and provide feedback by Friday'
          : null,
      readingTimeMinutes: (summaryWordCount / 200).ceil(),
    );
  }
}
