import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class ReminderAppScreen extends StatefulWidget {
  const ReminderAppScreen({super.key});

  @override
  State<ReminderAppScreen> createState() => _ReminderAppScreenState();
}

class _ReminderAppScreenState extends State<ReminderAppScreen> {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();
    const settings = InitializationSettings(android: android, iOS: ios);
    await _plugin.initialize(settings);
    setState(() => _initialized = true);
  }

  Future<void> _notifyNow() async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'default_channel',
        'General',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );
    await _plugin.show(0, 'Reminder', 'This is your reminder!', details);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reminder (Local Notifications)')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_initialized
                ? 'Notifications ready'
                : 'Initializing notifications...'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _initialized ? _notifyNow : null,
              child: const Text('Notify Now'),
            ),
          ],
        ),
      ),
    );
  }
}


