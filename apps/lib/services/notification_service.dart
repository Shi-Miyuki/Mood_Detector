import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: android);

    await _plugin.initialize(settings);
  }

  static Future<void> showNotification() async {
    const androidDetails = AndroidNotificationDetails(
      'mood_channel',
      'Mood Reminder',
      channelDescription: 'Reminder untuk isi mood diary',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const details = NotificationDetails(android: androidDetails);

    print("NOTIF TRIGGERED");

    await _plugin.show(
      0,
      "Mood Diary",
      "Jangan lupa isi diary hari ini",
      details,
    );

    print("NOTIF DONE");
  }
}