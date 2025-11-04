import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'apps/todo_app.dart';
import 'apps/news_reader.dart';
import 'apps/chat_ui.dart';
import 'apps/notes_provider.dart';
import 'apps/weather_app.dart';
import 'apps/expense_tracker.dart';
import 'apps/photo_gallery.dart';
import 'apps/reminder_app.dart';
import 'apps/firebase_login.dart';
import 'apps/profile_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleThemeMode(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Mini Projects',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      themeMode: _themeMode,
      home: HomeMenu(
        onThemeToggle: _toggleThemeMode,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeMenu extends StatelessWidget {
  final Function(bool) onThemeToggle;
  final bool isDarkMode;

  const HomeMenu({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = <_DemoItem>[
      _DemoItem('Project 1: Profile App', const ProfileAppScreen()),
      _DemoItem('Project 2: Todo App (Local State)', const TodoAppScreen()),
      _DemoItem('Project 3: News Reader App', const NewsReaderScreen()),
      _DemoItem('Project 4: Chat UI Clone', const ChatUiScreen()),
      _DemoItem('Project 5: Note App (Provider)', const NotesProviderScreen()),
      _DemoItem('Project 6: Weather App', const WeatherAppScreen()),
      _DemoItem('Project 7: Expense Tracker', const ExpenseTrackerScreen()),
      _DemoItem('Project 8: Photo Gallery', const PhotoGalleryScreen()),
      _DemoItem('Project 9: Reminder App', const ReminderAppScreen()),
      _DemoItem('Project 10: Firebase Login (Mock)', const FirebaseLoginScreen()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Mini Projects'),
        centerTitle: true,
        actions: [
          Row(
            children: [
              Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode, size: 20),
              const SizedBox(width: 8),
              Switch(value: isDarkMode, onChanged: onThemeToggle),
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            title: Text(item.title),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => item.screen),
            ),
          );
        },
      ),
    );
  }
}

class _DemoItem {
  final String title;
  final Widget screen;
  const _DemoItem(this.title, this.screen);
}

