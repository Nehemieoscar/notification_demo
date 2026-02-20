import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  NotificationService._internal();

  factory NotificationService() {
    return _instance;
  }

  Future<void> initializeNotifications() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Only configure Android in this app (iOS features removed)
    final InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
    );

    await flutterLocalNotificationsPlugin.initialize(initSettings);
  }

  // 1. Notifikasyon imedya
  Future<void> showImmediateNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'immediate_channel',
          'Immediate Notifications',
          channelDescription: 'Notifikasyon ki parèt imedyatman',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      1,
      'Notifikasyon Imedya',
      'Sa a se yon notifikasyon ki parèt imedyatman!',
      notificationDetails,
    );
  }

  // 2. Notifikasyon pwograme
  Future<void> showScheduledNotification() async {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    final tz.TZDateTime scheduledDate = now.add(const Duration(seconds: 5));

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'scheduled_channel',
          'Scheduled Notifications',
          channelDescription: 'Notifikasyon pwograme pou pita',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.zonedSchedule(
      2,
      'Notifikasyon Pwograme',
      'Sa a se yon notifikasyon pwograme ki parèt apre 5 segond!',
      scheduledDate,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.alarmClock,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  // 3. Notifikasyon ki repete
  Future<void> showRepeatingNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'repeating_channel',
          'Repeating Notifications',
          channelDescription: 'Notifikasyon ki repete chak minit',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.periodicallyShow(
      3,
      'Notifikasyon Repete',
      'Sa a repete chak minit!',
      RepeatInterval.everyMinute,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.alarmClock,
    );
  }

  // 4. Notifikasyon ak tèks long
  Future<void> showBigTextNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'bigtext_channel',
          'Big Text Notifications',
          channelDescription: 'Notifikasyon ak tèks long',
          importance: Importance.max,
          priority: Priority.high,
          styleInformation: BigTextStyleInformation(
            'Sa a se yon notifikasyon ak anpil tèks sou li. '
            'Ou ka genyen tèks ki pi long pase nòmal ak li ap parèt '
            'kankou yon karèn ak tèks ekspande. Sa a vrèman itil '
            'pou resèt oswa mesaj long!',
            contentTitle: 'Notifikasyon Big Text',
            summaryText: 'Tèks long...',
          ),
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      4,
      'Notifikasyon Big Text',
      'Sa a se yon notifikasyon ak tèks long!',
      notificationDetails,
    );
  }

  // 5. Notifikasyon ak bouton aksyon
  Future<void> showActionNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'action_channel',
          'Action Notifications',
          channelDescription: 'Notifikasyon ak bouton aksyon',
          importance: Importance.max,
          priority: Priority.high,
          actions: <AndroidNotificationAction>[
            AndroidNotificationAction(
              'id_1',
              'Pou Repmèt',
              cancelNotification: true,
            ),
            AndroidNotificationAction(
              'id_2',
              'Anile',
              cancelNotification: true,
            ),
          ],
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      5,
      'Notifikasyon ak Bouton',
      'Cliko sou bouton aksyon yo!',
      notificationDetails,
    );
  }

  // Anile notifikasyon ki repete
  Future<void> cancelRepeatingNotification() async {
    await flutterLocalNotificationsPlugin.cancel(3);
  }
}
