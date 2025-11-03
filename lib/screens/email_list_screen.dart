import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/email_provider.dart';
import '../widgets/email_card.dart';
import 'email_detail_screen.dart';

class EmailListScreen extends StatelessWidget {
  final String category;

  const EmailListScreen({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          category,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF1E293B),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(
            color: Color(0xFFE2E8F0),
            height: 1,
          ),
        ),
      ),
      body: Consumer<EmailProvider>(
        builder: (context, emailProvider, child) {
          var emails = emailProvider.emails;

          // Filter based on category
          if (category == 'Unread') {
            emails = emails.where((e) => !e.isRead).toList();
          } else if (category == 'Important') {
            emails = emails.where((e) => e.labels.contains('important')).toList();
          } else if (category == 'Archived') {
            emails = emails.where((e) => e.labels.contains('archived')).toList();
          }

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: emails.length,
            itemBuilder: (context, index) {
              return EmailCard(
                email: emails[index],
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EmailDetailScreen(email: emails[index]),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
