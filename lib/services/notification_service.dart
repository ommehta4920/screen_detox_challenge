import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
  FlutterLocalNotificationsPlugin();

  static Future init() async {
    const AndroidInitializationSettings android =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
    InitializationSettings(android: android);

    await _plugin.initialize(settings);
  }

  static Future showSuccess() async {
    const AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      'success_channel',
      'Success',
      importance: Importance.high,
    );

    const NotificationDetails details =
    NotificationDetails(android: androidDetails);

    await _plugin.show(
      0,
      'Detox Completed 🎉',
      'Great job staying screen-free!',
      details,
    );
  }
}
