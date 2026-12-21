import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// Handler untuk pesan yang masuk saat aplikasi di background / terminated.
/// Wajib berupa top-level function.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('FCM background message: ${message.messageId} - ${message.notification?.title}');
}

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static Future<void> init() async {
    // 1. Minta izin notifikasi (wajib untuk Android 13+)
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('Notification permission status: ${settings.authorizationStatus}');

    // 2. Ambil FCM Token (copy token ini untuk tes kirim dari Firebase Console)
    final token = await _messaging.getToken();
    debugPrint('FCM Token: $token');

    // 3. Pantau jika token di-refresh
    _messaging.onTokenRefresh.listen((newToken) {
      debugPrint('FCM Token refreshed: $newToken');
    });

    // 4. Listener pesan saat aplikasi sedang terbuka (foreground)
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint(
        'FCM foreground: ${message.notification?.title} - ${message.notification?.body}',
      );
    });

    // 5. Listener saat user mengetuk notifikasi untuk membuka aplikasi
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('FCM opened app from notification: ${message.data}');
    });
  }
}