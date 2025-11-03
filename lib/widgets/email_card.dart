import 'package:flutter/material.dart';
import '../models/email_model.dart';
import '../utils/date_formatter.dart';

class EmailCard extends StatelessWidget {
  final Email email;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool isSelected;

  const EmailCard({
    Key? key,
    required this.email,
    required this.onTap,
    this.onLongPress,
    this.isSelected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? Color(0xFF6366F1)
              : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                SizedBox(height: 12),
                _buildSubject(),
                SizedBox(height: 8),
                _buildPreview(),
                if (email.labels.isNotEmpty || email.hasAttachments) ...[
                  SizedBox(height: 12),
                  _buildFooter(),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        // Avatar
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF6366F1).withOpacity(0.3),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: email.avatarUrl != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                email.avatarUrl!,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildAvatarText(),
              ),
            )
                : _buildAvatarText(),
          ),
        ),
        SizedBox(width: 12),

        // Sender Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      email.sender,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: email.isRead ? FontWeight.w500 : FontWeight.w700,
                        color: Color(0xFF1E293B),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (!email.isRead)
                    Container(
                      width: 8,
                      height: 8,
                      margin: EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        color: Color(0xFF6366F1),
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
              SizedBox(height: 2),
              Text(
                DateFormatter.formatRelative(email.timestamp),
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),

        // Priority Indicator
        if (email.priority == 3)
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Color(0xFFEF4444).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.priority_high,
              size: 16,
              color: Color(0xFFEF4444),
            ),
          ),
      ],
    );
  }

  Widget _buildAvatarText() {
    return Text(
      email.sender.isNotEmpty ? email.sender[0].toUpperCase() : 'U',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    );
  }

  Widget _buildSubject() {
    return Text(
      email.subject,
      style: TextStyle(
        fontSize: 15,
        fontWeight: email.isRead ? FontWeight.w500 : FontWeight.w700,
        color: Color(0xFF1E293B),
        height: 1.3,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildPreview() {
    return Text(
      email.preview,
      style: TextStyle(
        fontSize: 14,
        color: Color(0xFF64748B),
        height: 1.4,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildFooter() {
    return Row(
      children: [
        // Labels
        if (email.labels.isNotEmpty)
          Expanded(
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: email.labels.take(2).map((label) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getLabelColor(label).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: _getLabelColor(label),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

        // Attachment Icon
        if (email.hasAttachments)
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Color(0xFF64748B).withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              Icons.attach_file,
              size: 14,
              color: Color(0xFF64748B),
            ),
          ),
      ],
    );
  }

  Color _getLabelColor(String label) {
    switch (label.toLowerCase()) {
      case 'important':
        return Color(0xFFEF4444);
      case 'work':
        return Color(0xFF3B82F6);
      case 'personal':
        return Color(0xFF10B981);
      case 'archived':
        return Color(0xFF64748B);
      case 'urgent':
        return Color(0xFFF59E0B);
      default:
        return Color(0xFF8B5CF6);
    }
  }
}
