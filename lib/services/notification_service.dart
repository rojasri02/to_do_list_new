
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../models/task_model.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  static const AndroidNotificationDetails _androidDetails =
  AndroidNotificationDetails(
    'dailydoo_task_channel',
    'DailyDoo Task Reminders',
    channelDescription: 'Reminders for your DailyDoo tasks',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    enableVibration: true,
  );

  static Future<void> initialize() async {
    tzdata.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));

    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );

    await _notifications.initialize(settings: settings);

    final android = _notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await android?.requestNotificationsPermission();
  }

  static int _notificationId(String taskId) {
    return int.tryParse(taskId)?.abs() ?? taskId.hashCode.abs();
  }

  static DateTime? _parseTaskDateTime(TaskModel task) {
    try {
      final dateParts = task.date.split('-');
      if (dateParts.length != 3) return null;

      final year = int.parse(dateParts[0]);
      final month = int.parse(dateParts[1]);
      final day = int.parse(dateParts[2]);

      final timeParts = task.time.trim().split(RegExp(r'\s+'));
      final clockParts = timeParts[0].split(':');

      if (clockParts.length != 2) return null;

      int hour = int.parse(clockParts[0]);
      final minute = int.parse(clockParts[1]);

      if (timeParts.length > 1) {
        final period = timeParts[1].toUpperCase();

        if (period == 'PM' && hour != 12) hour += 12;
        if (period == 'AM' && hour == 12) hour = 0;
      }

      return DateTime(year, month, day, hour, minute);
    } catch (_) {
      return null;
    }
  }

  static Future<void> scheduleTask(TaskModel task) async {
    final id = _notificationId(task.id);

    if (task.isCompleted) {
      await _notifications.cancel(id: id);
      return;
    }

    final dateTime = _parseTaskDateTime(task);

    if (dateTime == null || !dateTime.isAfter(DateTime.now())) {
      await _notifications.cancel(id: id);
      return;
    }

    await _notifications.cancel(id: id);

    await _notifications.zonedSchedule(
      id: id,
      title: 'DailyDoo Reminder 🔔',
      body: 'It is time for: ${task.title}',
      scheduledDate: tz.TZDateTime.from(dateTime, tz.local),
      notificationDetails: const NotificationDetails(
        android: _androidDetails,
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      payload: task.id,
    );
  }

  static Future<void> cancelTask(String taskId) async {
    await _notifications.cancel(id: _notificationId(taskId));
  }

  static Future<void> scheduleAllTasks(List<TaskModel> tasks) async {
    for (final task in tasks) {
      await scheduleTask(task);
    }
  }

  static Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }
}
