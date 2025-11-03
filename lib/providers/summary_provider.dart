import 'package:flutter/foundation.dart';
import '../models/summary_model.dart';
import '../services/summary_service.dart';

class SummaryProvider with ChangeNotifier {
  final SummaryService _summaryService = SummaryService();

  final Map<String, EmailSummary> _summaries = {};
  bool _isLoading = false;
  String? _error;
  SummaryLength _defaultLength = SummaryLength.medium;

  // Getters
  Map<String, EmailSummary> get summaries => _summaries;
  List<EmailSummary> get allSummaries => _summaries.values.toList();
  bool get isLoading => _isLoading;
  String? get error => _error;
  SummaryLength get defaultLength => _defaultLength;

  // Get summary count
  int get summaryCount => _summaries.length;

  // Get total time saved
  int get totalTimeSaved {
    return _summaries.values.fold<int>(
      0,
          (sum, summary) => sum + summary.timeSavedMinutes,
    );
  }

  // Get average compression ratio
  double get averageCompressionRatio {
    if (_summaries.isEmpty) return 0.0;
    final total = _summaries.values.fold<double>(
      0.0,
          (sum, summary) => sum + summary.compressionRatio,
    );
    return total / _summaries.length;
  }

  // Generate summary
  Future<EmailSummary?> generateSummary(
      String emailId,
      String emailBody, {
        SummaryLength? length,
      }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final summary = await _summaryService.generateSummary(
        emailId,
        emailBody,
        length: length ?? _defaultLength,
      );

      _summaries[emailId] = summary;
      _isLoading = false;
      notifyListeners();

      return summary;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  // Generate summary with OpenAI
  Future<EmailSummary?> generateSummaryWithAI(
      String emailId,
      String emailBody,
      String apiKey,
      ) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final summary = await _summaryService.generateSummaryWithOpenAI(
        emailId,
        emailBody,
        apiKey,
      );

      _summaries[emailId] = summary;
      _isLoading = false;
      notifyListeners();

      return summary;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  // Get summary by email ID
  EmailSummary? getSummary(String emailId) {
    return _summaries[emailId];
  }

  // Check if summary exists
  bool hasSummary(String emailId) {
    return _summaries.containsKey(emailId);
  }

  // Remove summary
  void removeSummary(String emailId) {
    _summaries.remove(emailId);
    notifyListeners();
  }

  // Clear all summaries
  void clearAllSummaries() {
    _summaries.clear();
    _summaryService.clearCache();
    notifyListeners();
  }

  // Set default summary length
  void setDefaultLength(SummaryLength length) {
    _defaultLength = length;
    notifyListeners();
  }

  // Get summaries by sentiment
  List<EmailSummary> getSummariesBySentiment(String sentiment) {
    return _summaries.values
        .where((summary) =>
    summary.sentiment.toLowerCase() == sentiment.toLowerCase())
        .toList();
  }

  // Get recent summaries
  List<EmailSummary> getRecentSummaries({int limit = 10}) {
    final summariesList = _summaries.values.toList();
    summariesList.sort((a, b) => b.generatedAt.compareTo(a.generatedAt));
    return summariesList.take(limit).toList();
  }

  // Get summaries statistics
  Map<String, dynamic> getStatistics() {
    return _summaryService.getSummaryStats();
  }

  // Batch generate summaries
  Future<void> batchGenerateSummaries(
      List<Map<String, String>> emails,
      ) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final summaries = await _summaryService.batchGenerateSummaries(emails);

      for (var summary in summaries) {
        _summaries[summary.emailId] = summary;
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get sentiment distribution
  Map<String, int> getSentimentDistribution() {
    final distribution = <String, int>{};

    for (var summary in _summaries.values) {
      final sentiment = summary.sentiment;
      distribution[sentiment] = (distribution[sentiment] ?? 0) + 1;
    }

    return distribution;
  }

  // Get summaries with action items
  List<EmailSummary> getSummariesWithActions() {
    return _summaries.values
        .where((summary) => summary.actionItems != null)
        .toList();
  }

  // Search summaries
  List<EmailSummary> searchSummaries(String query) {
    if (query.isEmpty) return allSummaries;

    return _summaries.values.where((summary) {
      return summary.summary.toLowerCase().contains(query.toLowerCase()) ||
          summary.keyPoints.any(
                (point) => point.toLowerCase().contains(query.toLowerCase()),
          );
    }).toList();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
