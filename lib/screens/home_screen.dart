import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/email_provider.dart';
import '../widgets/email_card.dart';
import '../widgets/search_bar.dart' as custom;
import 'email_detail_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<EmailProvider>(context, listen: false).loadEmails();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildSearchBar(),
            _buildTabBar(),
            Expanded(child: _buildEmailList()),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF6366F1).withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              'assets/images/logo.png',
              width: 32,
              height: 32,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.mail, color: Colors.white, size: 32),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MailDigest',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'Smart Email Summaries',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingsScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: custom.CustomSearchBar(
        onSearch: (query) {
          setState(() {
            _searchQuery = query;
          });
        },
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: Color(0xFF6366F1),
        unselectedLabelColor: Color(0xFF64748B),
        indicatorColor: Color(0xFF6366F1),
        indicatorWeight: 3,
        labelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal, fontSize: 14),
        tabs: [
          Tab(text: 'All'),
          Tab(text: 'Unread'),
          Tab(text: 'Important'),
          Tab(text: 'Archived'),
        ],
      ),
    );
  }

  Widget _buildEmailList() {
    return Consumer<EmailProvider>(
      builder: (context, emailProvider, child) {
        if (emailProvider.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6366F1)),
            ),
          );
        }

        var emails = emailProvider.emails;

        // Filter based on search query
        if (_searchQuery.isNotEmpty) {
          emails = emails.where((email) {
            return email.subject.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                email.sender.toLowerCase().contains(_searchQuery.toLowerCase());
          }).toList();
        }

        // Filter based on tab
        switch (_tabController.index) {
          case 1: // Unread
            emails = emails.where((e) => !e.isRead).toList();
            break;
          case 2: // Important
            emails = emails.where((e) => e.labels.contains('important')).toList();
            break;
          case 3: // Archived
            emails = emails.where((e) => e.labels.contains('archived')).toList();
            break;
        }

        if (emails.isEmpty) {
          return _buildEmptyState();
        }

        return TabBarView(
          controller: _tabController,
          children: List.generate(4, (index) {
            return RefreshIndicator(
              onRefresh: () async {
                await emailProvider.loadEmails();
              },
              color: Color(0xFF6366F1),
              child: ListView.builder(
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
              ),
            );
          }),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/empty_state.png',
            width: 200,
            height: 200,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.inbox, size: 100, color: Colors.grey[300]),
          ),
          SizedBox(height: 24),
          Text(
            'No emails found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Your inbox is empty or no emails match your filter',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFAB() {
    return FloatingActionButton.extended(
      onPressed: () {
        // Compose new email
      },
      backgroundColor: Color(0xFF6366F1),
      icon: Icon(Icons.edit),
      label: Text('Compose'),
    );
  }
}
