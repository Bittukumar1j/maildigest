import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import 'providers/email_provider.dart';
import 'providers/summary_provider.dart';
import 'providers/theme_provider.dart';

// Screens
import 'screens/home_screen.dart';

// Theme
import 'theme/app_theme.dart';

// Services
import 'services/email_service.dart';

// Utils
import 'utils/helpers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services
  await EmailService().initialize();

  runApp(const MailDigestApp());
}

class MailDigestApp extends StatelessWidget {
  const MailDigestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Theme Provider
        ChangeNotifierProvider(create: (_) => ThemeProvider()),

        // Email Provider
        ChangeNotifierProvider(create: (_) => EmailProvider()),

        // Summary Provider
        ChangeNotifierProvider(create: (_) => SummaryProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'MailDigest',
            debugShowCheckedModeBanner: false,

            // Theme
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,

            // Navigator Key for global context access
            navigatorKey: NavigatorKey.key,

            // Home Screen
            home: const HomeScreen(),

            // Builder for error handling
            builder: (context, widget) {
              // Handle text scaling - FIXED
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(
                    MediaQuery.of(context).textScaleFactor.clamp(0.8, 1.2),
                  ),
                ),
                child: widget!,
              );
            },
          );
        },
      ),
    );
  }
}
