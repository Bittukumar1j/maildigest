import 'dart:async';
import 'dart:math';
import '../models/email_model.dart';

class EmailService {
  // Singleton pattern
  static final EmailService _instance = EmailService._internal();
  factory EmailService() => _instance;
  EmailService._internal();

  final List<Email> _emails = [];
  final StreamController<List<Email>> _emailStreamController =
  StreamController<List<Email>>.broadcast();

  Stream<List<Email>> get emailStream => _emailStreamController.stream;
  List<Email> get emails => List.unmodifiable(_emails);

  // Initialize with dummy data
  Future<void> initialize() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _emails.addAll(_generateDummyEmails());
    _emailStreamController.add(_emails);
  }

  // Fetch all emails
  Future<List<Email>> fetchEmails() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    if (_emails.isEmpty) {
      _emails.addAll(_generateDummyEmails());
    }
    _emailStreamController.add(_emails);
    return _emails;
  }

  // Fetch email by ID
  Future<Email?> fetchEmailById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _emails.firstWhere((email) => email.id == id);
    } catch (e) {
      return null;
    }
  }

  // Mark email as read
  Future<bool> markAsRead(String emailId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final index = _emails.indexWhere((email) => email.id == emailId);
      if (index != -1) {
        _emails[index] = _emails[index].copyWith(isRead: true);
        _emailStreamController.add(_emails);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Mark email as unread
  Future<bool> markAsUnread(String emailId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final index = _emails.indexWhere((email) => email.id == emailId);
      if (index != -1) {
        _emails[index] = _emails[index].copyWith(isRead: false);
        _emailStreamController.add(_emails);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Archive email
  Future<bool> archiveEmail(String emailId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      final index = _emails.indexWhere((email) => email.id == emailId);
      if (index != -1) {
        final currentLabels = List<String>.from(_emails[index].labels);
        if (!currentLabels.contains('archived')) {
          currentLabels.add('archived');
        }
        _emails[index] = _emails[index].copyWith(labels: currentLabels);
        _emailStreamController.add(_emails);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Delete email
  Future<bool> deleteEmail(String emailId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      _emails.removeWhere((email) => email.id == emailId);
      _emailStreamController.add(_emails);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Add label to email
  Future<bool> addLabel(String emailId, String label) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final index = _emails.indexWhere((email) => email.id == emailId);
      if (index != -1) {
        final currentLabels = List<String>.from(_emails[index].labels);
        if (!currentLabels.contains(label)) {
          currentLabels.add(label);
        }
        _emails[index] = _emails[index].copyWith(labels: currentLabels);
        _emailStreamController.add(_emails);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Remove label from email
  Future<bool> removeLabel(String emailId, String label) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      final index = _emails.indexWhere((email) => email.id == emailId);
      if (index != -1) {
        final currentLabels = List<String>.from(_emails[index].labels);
        currentLabels.remove(label);
        _emails[index] = _emails[index].copyWith(labels: currentLabels);
        _emailStreamController.add(_emails);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Search emails
  Future<List<Email>> searchEmails(String query) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (query.isEmpty) return _emails;

    return _emails.where((email) {
      return email.subject.toLowerCase().contains(query.toLowerCase()) ||
          email.sender.toLowerCase().contains(query.toLowerCase()) ||
          email.body.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Filter emails by label
  List<Email> filterByLabel(String label) {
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

  // Get unread count
  int getUnreadCount() {
    return _emails.where((email) => !email.isRead).length;
  }

  // Refresh emails
  Future<void> refresh() async {
    await fetchEmails();
  }

  // Clear all emails
  void clearEmails() {
    _emails.clear();
    _emailStreamController.add(_emails);
  }

  // Dispose
  void dispose() {
    _emailStreamController.close();
  }

  // Generate dummy emails
  List<Email> _generateDummyEmails() {
    final random = Random();
    final senders = [
      {'name': 'Sarah Johnson', 'email': 'sarah.johnson@company.com'},
      {'name': 'Michael Chen', 'email': 'michael.chen@tech.io'},
      {'name': 'Emma Williams', 'email': 'emma.w@startup.com'},
      {'name': 'David Martinez', 'email': 'david.m@enterprise.net'},
      {'name': 'Lisa Anderson', 'email': 'lisa.anderson@business.com'},
      {'name': 'Robert Taylor', 'email': 'robert.t@corporation.com'},
      {'name': 'Jennifer Brown', 'email': 'jennifer.b@agency.com'},
      {'name': 'James Wilson', 'email': 'james.wilson@firm.com'},
    ];

    final subjects = [
      'Q4 Financial Report Review',
      'Project Proposal - Web Redesign',
      'Team Meeting Schedule Update',
      'Important: Security Policy Changes',
      'Welcome to MailDigest!',
      'Invoice #12345 - Payment Reminder',
      'New Feature Release Notes',
      'Weekly Newsletter - Industry Insights',
      'Action Required: Approve Budget',
      'Quarterly Performance Review',
      'Customer Feedback Summary',
      'System Maintenance Notice',
    ];

    final bodies = [
      'Hi there,\n\nI wanted to follow up on our previous discussion regarding the Q4 financial report. The numbers look promising, and I think we should schedule a meeting to discuss the next steps.\n\nPlease review the attached document and let me know your thoughts by Friday.\n\nBest regards,',
      'Hello,\n\nI hope this email finds you well. I am writing to propose a complete redesign of our company website. The current design is outdated, and we need a modern, responsive interface that better represents our brand.\n\nI have prepared a detailed proposal that outlines the scope, timeline, and budget. Would you be available for a call next week to discuss this further?\n\nLooking forward to your feedback.',
      'Team,\n\nQuick update on our meeting schedule for this week. We will be moving the Wednesday standup to Thursday at 10 AM due to a conflict with the client presentation.\n\nPlease update your calendars accordingly and let me know if you have any concerns.\n\nThanks!',
      'Dear Team Members,\n\nThis is an important notice regarding updates to our company security policies. Effective immediately, all employees must enable two-factor authentication on their accounts.\n\nPlease complete this setup by the end of the week. Instructions have been sent to your company email.\n\nThank you for your cooperation.',
      'Welcome to MailDigest!\n\nWe are excited to have you on board. MailDigest uses AI to generate intelligent summaries of your emails, helping you save time and stay organized.\n\nHere are some tips to get started:\n- Connect your email accounts\n- Customize your summary preferences\n- Enable notifications for important emails\n\nIf you have any questions, our support team is here to help.\n\nHappy emailing!',
      'Hello,\n\nThis is a friendly reminder that invoice #12345 for \$2,500 is now due. Payment was expected on October 15th.\n\nPlease process the payment at your earliest convenience. If you have already sent the payment, please disregard this message.\n\nThank you for your business!',
    ];

    final labels = <List<String>>[
      ['work', 'important'],
      ['personal'],
      ['work'],
      ['important', 'urgent'],
      <String>[],
      ['work', 'finance'],
      ['product'],
      ['newsletter'],
    ];

    return List.generate(15, (index) {
      final sender = senders[random.nextInt(senders.length)];
      final now = DateTime.now();

      return Email(
        id: 'email_${index + 1}',
        sender: sender['name']!,
        senderEmail: sender['email']!,
        subject: subjects[random.nextInt(subjects.length)],
        body: bodies[random.nextInt(bodies.length)],
        timestamp: now.subtract(Duration(
          hours: random.nextInt(72),
          minutes: random.nextInt(60),
        )),
        isRead: random.nextBool(),
        labels: labels[random.nextInt(labels.length)],
        priority: random.nextInt(3) + 1,
        hasAttachments: random.nextBool(),
        attachments: random.nextBool()
            ? <String>['document.pdf', 'presentation.pptx']
            : <String>[],
      );
    });
  }
}
