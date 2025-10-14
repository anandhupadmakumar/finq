import 'dart:convert';

import 'package:finq/model/blogs/blogs_modal.dart';
import 'package:finq/model/offers/offers_modal.dart';
import 'package:finq/view/blogs/blogs_screen.dart';
import 'package:finq/view/events/event_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:get/get.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../view/news/new_screen.dart';
import '../../../view/offers/offer_screen.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp();
      print("Firebase initialized in background handler");
    }

    // await NotificationService.instance.showNotification(message);
    print("Background message received: ${message.data}");
  } catch (e, stackTrace) {
    print("Error in background handler: $e");
    print(stackTrace);
  }
}

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();
  final _messaging = FirebaseMessaging.instance;
  final _localNotification = FlutterLocalNotificationsPlugin();
  bool isFlutterLocalNotificationInitialized = false;

  Future<void> initialize() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true, // Required to display a heads up notification
      badge: true,
      sound: true,
    );
    await _requestPermission();
    await setupFlutterNotification();
    await setupMessageHandlers();

    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        print("Notification clicked when app was terminated: ${message.data}");
        selectNotification(jsonEncode(message.data));
      }
    });
  }

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission();
    print('Request permission: ${settings.authorizationStatus}');
  }

  Future<void> setupFlutterNotification() async {
    const channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    await _localNotification
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    const initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettingsDarwin = DarwinInitializationSettings();
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _localNotification.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        print('Notification tapped with payload: ${details.payload}');
        selectNotification(details.payload);
      },
    );
  }

  Future<void> showNotification(RemoteMessage message) async {
    var notification = message.notification;
    final androidNotification = notification?.android;

    if (notification == null) {
      print('Notification or Android-specific details are missing.');
      return;
    }

    await _localNotification.show(
      notification.hashCode,
      notification.title ?? 'No Title',
      HtmlHelper.stripHtml(notification.body ?? '') ?? 'No Body',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription:
              'This channel is used for important notifications.',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
          visibility: NotificationVisibility.public,
        ),
        iOS: DarwinNotificationDetails(
          badgeNumber: 1,
          sound: 'default',
        ),
      ),
      payload: jsonEncode(message.data),
    );
  }

  Future<void> selectNotification(String? payload) async {
    if (payload != null && payload.isNotEmpty) {
      try {
        // Decode the payload string (it should be valid JSON)

        Map<String, dynamic> data = jsonDecode(payload);
        print('notification payload $data');
        // Print the decoded data
        if (data.isNotEmpty) {
          switch (data['key1']) {
            case 'events':
              Get.to(() => const EventScreen());

              break;
            case 'news':
              Get.to(() => const NewsScreen());

              break;
            case 'offers':
              Get.to(() => const OfferScreen());

              break;
            case 'blog':
              Get.to(() => const BlogsScreen());

              break;
            default:
          }
        }
        // Navigate to the next screen with decoded payload
      } catch (e) {
        // Handle any errors in case of an invalid JSON format
        print('Error decoding payload: $e');
      }
    }
  }

  checkIsUserLoginNotification() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isUserLogin = prefs.getBool('is_user_login') ?? false;

    String apiToken = prefs.getString('uniq_api_token') ?? '';
    if (isUserLogin && apiToken.isNotEmpty) {
      // homeController.dashboardApi();
    } else {}
  }

  Future<void> setupMessageHandlers() async {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      // Handle message when the app is opened from a notification

      print('came when app is opened');
      selectNotification(jsonEncode(message.data));
    });

    FirebaseMessaging.onMessage.listen(
      (message) async {
        print('came when app is onMessage ${message.data}');
        //
        showNotification(message);
      },
    );
  }

  static Future<void> subscribeToTopic() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isSubscribed = prefs.getBool('is_subscribed_to_topic') ?? false;

    if (!isSubscribed) {
      try {
        const topic = 'all_devices';
        // Subscribe to the topic
        await messaging.subscribeToTopic(topic);
        prefs.setBool('is_subscribed_to_topic', true);
        print('Successfully subscribed to topic: $topic');
      } catch (e) {
        print('Error subscribing to topic: $e');
      }
    } else {
      print('Already subscribed to topic.');
    }
  }

  Future<void> unsubscribeFromTopic() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isSubscribed = prefs.getBool('is_subscribed_to_topic') ?? false;
    print('isSub $isSubscribed');

    if (isSubscribed) {
      try {
        const topic = 'all_devices';
        // Unsubscribe from the topic
        await _messaging.unsubscribeFromTopic(topic);
        prefs.setBool('is_subscribed_to_topic', false);
        print('Successfully unsubscribed from topic: $topic');
      } catch (e) {
        print('Error unsubscribing from topic: $e');
      }
    } else {
      print('Not subscribed to topic.');
    }
  }

  static Future<void> ensureAPNSToken() async {
    try {
      String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
      if (apnsToken == null) {
        print("APNS token is not set yet. Retrying later...");
        return; // Exit if the APNS token is not yet set
      }
      print("APNS Token: $apnsToken");
      // Use the APNS token as needed in your logic
    } catch (e) {
      print("Error retrieving APNS token: $e");
    }
  }
}

class HtmlHelper {
  static String stripHtml(String text) {
    // The regular expression is simplified for an HTML tag (opening or
    // closing) or an HTML escape. We might want to skip over such expressions
    // when estimating the text directionality.
    return text.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '');
  }
}
