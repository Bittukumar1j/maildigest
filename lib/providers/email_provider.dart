import 'package:flutter/foundation.dart';
import '../models/email_model.dart';
import '../services/email_service.dart';

class EmailProvider with ChangeNotifier {
  final EmailService _emailService = EmailService();

  List<Email> _emails = [];
  List<Email> _filteredEmails = [];
  bool _isLoading = false;
  String? _error;
  String _currentFilter = 'all';
  String _searchQuery = '';

  // Getters
  List<Email> get emails => _filteredEmails.isEmpty && _searchQuery.isEmpty
      ? _emails
      : _filteredEmails;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get currentFilter => _currentFilter;
  String get searchQuery => _searchQuery;

  // Get unread count
  int get unreadCount => _emails.where((email) => !email.isRead).length;

  // Get important count
  int get importantCount =>
      _emails.where((email) => email.isImportant).length;

  // Get archived count
  int get archivedCount =>
      _emails.where((email) => email.isArchived).length;

  EmailProvider() {
    _initializeEmailStream();
  }

  // Initialize email stream
  void _initializeEmailStream() {
    _emailService.emailStream.listen((emails) {
      _emails = emails;
      _applyFilters();
      notifyListeners();
    });
  }

  // Load emails
  Future<void> loadEmails() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _emails = await _emailService.fetchEmails();
      _applyFilters();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Refresh emails
  Future<void> refreshEmails() async {
    await loadEmails();
  }

  // Get email by ID
  Email? getEmailById(String id) {
    try {
      return _emails.firstWhere((email) => email.id == id);
    } catch (e) {
      return null;
    }
  }

  // Mark email as read
  Future<void> markAsRead(String emailId) async {
    try {
      await _emailService.markAsRead(emailId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Mark email as unread
  Future<void> markAsUnread(String emailId) async {
    try {
      await _emailService.markAsUnread(emailId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Archive email
  Future<void> archiveEmail(String emailId) async {
    try {
      await _emailService.archiveEmail(emailId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Delete email
  Future<void> deleteEmail(String emailId) async {
    try {
      await _emailService.deleteEmail(emailId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Add label to email
  Future<void> addLabel(String emailId, String label) async {
    try {
      await _emailService.addLabel(emailId, label);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Remove label from email
  Future<void> removeLabel(String emailId, String label) async {
    try {
      await _emailService.removeLabel(emailId, label);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Search emails
  void searchEmails(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  // Clear search
  void clearSearch() {
    _searchQuery = '';
    _applyFilters();
    notifyListeners();
  }

  // Set filter
  void setFilter(String filter) {
    _currentFilter = filter;
    _applyFilters();
    notifyListeners();
  }

  // Apply filters
  void _applyFilters() {
    List<Email> result = List.from(_emails);

    // Apply search query
    if (_searchQuery.isNotEmpty) {
      result = result.where((email) {
        return email.subject.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            email.sender.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            email.body.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply category filter
    switch (_currentFilter.toLowerCase()) {
      case 'unread':
        result = result.where((email) => !email.isRead).toList();
        break;
      case 'important':
        result = result.where((email) => email.isImportant).toList();
        break;
      case 'archived':
        result = result.where((email) => email.isArchived).toList();
        break;
      case 'read':
        result = result.where((email) => email.isRead).toList();
        break;
      case 'all':
      default:
      // No additional filtering
        break;
    }

    _filteredEmails = result;
  }

  // Get emails by label
  List<Email> getEmailsByLabel(String label) {
    return _emails.where((email) => email.labels.contains(label)).toList();
  }

  // Get unread emails
  List<Email> getUnreadEmails() {
    return _emails.where((email) => !email.isRead).toList();
  }

  // Get important emails
  List<Email> getImportantEmails() {
    return _emails.where((email) => email.isImportant).toList();
  }

  // Bulk mark as read
  Future<void> bulkMarkAsRead(List<String> emailIds) async {
    try {
      for (var id in emailIds) {
        await _emailService.markAsRead(id);
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Bulk delete
  Future<void> bulkDelete(List<String> emailIds) async {
    try {
      for (var id in emailIds) {
        await _emailService.deleteEmail(id);
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Bulk archive
  Future<void> bulkArchive(List<String> emailIds) async {
    try {
      for (var id in emailIds) {
        await _emailService.archiveEmail(id);
      }
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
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
