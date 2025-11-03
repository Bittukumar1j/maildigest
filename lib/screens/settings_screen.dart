import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          'Settings',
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
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSection(
            'Appearance',
            [
              _buildThemeTile(context),
              _buildSwitchTile(
                'Compact View',
                'Show more emails on screen',
                false,
                    (value) {},
              ),
            ],
          ),
          SizedBox(height: 16),
          _buildSection(
            'AI Summary',
            [
              _buildSwitchTile(
                'Auto-generate summaries',
                'Automatically create summaries for new emails',
                true,
                    (value) {},
              ),
              _buildDropdownTile(
                'Summary Length',
                'Medium',
                ['Short', 'Medium', 'Long'],
                    (value) {},
              ),
            ],
          ),
          SizedBox(height: 16),
          _buildSection(
            'Notifications',
            [
              _buildSwitchTile(
                'Email Notifications',
                'Get notified for new emails',
                true,
                    (value) {},
              ),
              _buildSwitchTile(
                'Summary Ready',
                'Get notified when summary is ready',
                false,
                    (value) {},
              ),
            ],
          ),
          SizedBox(height: 16),
          _buildSection(
            'Account',
            [
              _buildTile(
                Icons.person_outline,
                'Profile',
                'Manage your account',
                    () {},
              ),
              _buildTile(
                Icons.email_outlined,
                'Email Accounts',
                'Connect email accounts',
                    () {},
              ),
              _buildTile(
                Icons.security_outlined,
                'Privacy & Security',
                'Manage your data',
                    () {},
              ),
            ],
          ),
          SizedBox(height: 16),
          _buildSection(
            'About',
            [
              _buildTile(
                Icons.info_outline,
                'About MailDigest',
                'Version 1.0.0',
                    () {},
              ),
              _buildTile(
                Icons.help_outline,
                'Help & Support',
                'Get help or contact us',
                    () {},
              ),
              _buildTile(
                Icons.article_outlined,
                'Terms & Privacy',
                'Read our policies',
                    () {},
              ),
            ],
          ),
          SizedBox(height: 32),
          _buildLogoutButton(context),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildThemeTile(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return ListTile(
          leading: Icon(
            themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            color: Color(0xFF6366F1),
          ),
          title: Text(
            'Dark Mode',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E293B),
            ),
          ),
          subtitle: Text(
            'Use dark theme',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF64748B),
            ),
          ),
          trailing: Switch(
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
            activeColor: Color(0xFF6366F1),
          ),
        );
      },
    );
  }

  Widget _buildSwitchTile(
      String title,
      String subtitle,
      bool value,
      ValueChanged<bool> onChanged,
      ) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: Color(0xFF1E293B),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: Color(0xFF64748B),
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Color(0xFF6366F1),
      ),
    );
  }

  Widget _buildDropdownTile(
      String title,
      String currentValue,
      List<String> options,
      ValueChanged<String?> onChanged,
      ) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: Color(0xFF1E293B),
        ),
      ),
      trailing: DropdownButton<String>(
        value: currentValue,
        items: options.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: onChanged,
        underline: SizedBox(),
        style: TextStyle(
          color: Color(0xFF6366F1),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildTile(
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap,
      ) {
    return ListTile(
      leading: Icon(icon, color: Color(0xFF6366F1)),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: Color(0xFF1E293B),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: Color(0xFF64748B),
        ),
      ),
      trailing: Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
      onTap: onTap,
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: ElevatedButton(
        onPressed: () {
          // Logout logic
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFFEF4444),
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout),
            SizedBox(width: 8),
            Text(
              'Logout',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
