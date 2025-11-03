class Email {
  final String id;
  final String sender;
  final String senderEmail;
  final String subject;
  final String body;
  final DateTime timestamp;
  final bool isRead;
  final String? avatarUrl;
  final List<String> labels;
  final List<String> attachments;
  final int priority; // 1: Low, 2: Normal, 3: High
  final String? replyTo;
  final bool hasAttachments;

  Email({
    required this.id,
    required this.sender,
    required this.senderEmail,
    required this.subject,
    required this.body,
    required this.timestamp,
    this.isRead = false,
    this.avatarUrl,
    this.labels = const [],
    this.attachments = const [],
    this.priority = 2,
    this.replyTo,
    this.hasAttachments = false,
  });

  // Create Email from JSON
  factory Email.fromJson(Map<String, dynamic> json) {
    return Email(
      id: json['id'] as String,
      sender: json['sender'] as String,
      senderEmail: json['senderEmail'] as String,
      subject: json['subject'] as String,
      body: json['body'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isRead: json['isRead'] as bool? ?? false,
      avatarUrl: json['avatarUrl'] as String?,
      labels: (json['labels'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
          [],
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
          [],
      priority: json['priority'] as int? ?? 2,
      replyTo: json['replyTo'] as String?,
      hasAttachments: json['hasAttachments'] as bool? ?? false,
    );
  }

  // Convert Email to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender': sender,
      'senderEmail': senderEmail,
      'subject': subject,
      'body': body,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'avatarUrl': avatarUrl,
      'labels': labels,
      'attachments': attachments,
      'priority': priority,
      'replyTo': replyTo,
      'hasAttachments': hasAttachments,
    };
  }

  // Create a copy with updated fields
  Email copyWith({
    String? id,
    String? sender,
    String? senderEmail,
    String? subject,
    String? body,
    DateTime? timestamp,
    bool? isRead,
    String? avatarUrl,
    List<String>? labels,
    List<String>? attachments,
    int? priority,
    String? replyTo,
    bool? hasAttachments,
  }) {
    return Email(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      senderEmail: senderEmail ?? this.senderEmail,
      subject: subject ?? this.subject,
      body: body ?? this.body,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      labels: labels ?? this.labels,
      attachments: attachments ?? this.attachments,
      priority: priority ?? this.priority,
      replyTo: replyTo ?? this.replyTo,
      hasAttachments: hasAttachments ?? this.hasAttachments,
    );
  }

  // Get email preview (first 100 characters)
  String get preview {
    if (body.length <= 100) return body;
    return '${body.substring(0, 100)}...';
  }

  // Check if email is important
  bool get isImportant => labels.contains('important') || priority == 3;

  // Check if email is archived
  bool get isArchived => labels.contains('archived');

  // Get priority label
  String get priorityLabel {
    switch (priority) {
      case 1:
        return 'Low';
      case 3:
        return 'High';
      default:
        return 'Normal';
    }
  }

  @override
  String toString() {
    return 'Email(id: $id, sender: $sender, subject: $subject, isRead: $isRead)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Email && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Email Category Enum
enum EmailCategory {
  inbox,
  sent,
  drafts,
  spam,
  trash,
  important,
  starred,
}

// Extension for EmailCategory
extension EmailCategoryExtension on EmailCategory {
  String get displayName {
    switch (this) {
      case EmailCategory.inbox:
        return 'Inbox';
      case EmailCategory.sent:
        return 'Sent';
      case EmailCategory.drafts:
        return 'Drafts';
      case EmailCategory.spam:
        return 'Spam';
      case EmailCategory.trash:
        return 'Trash';
      case EmailCategory.important:
        return 'Important';
      case EmailCategory.starred:
        return 'Starred';
    }
  }

  String get iconName {
    switch (this) {
      case EmailCategory.inbox:
        return 'inbox';
      case EmailCategory.sent:
        return 'send';
      case EmailCategory.drafts:
        return 'drafts';
      case EmailCategory.spam:
        return 'report';
      case EmailCategory.trash:
        return 'delete';
      case EmailCategory.important:
        return 'label_important';
      case EmailCategory.starred:
        return 'star';
    }
  }
}
