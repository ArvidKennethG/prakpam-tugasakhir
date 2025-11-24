import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  // ============================================================
  // INIT
  // ============================================================
  static Future<void> init() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');

    const initSettings = InitializationSettings(android: androidInit);

    await _plugin.initialize(initSettings);

    // Default general channel
    const AndroidNotificationChannel generalChannel = AndroidNotificationChannel(
      'general_channel',
      'General Notifications',
      description: 'Umum untuk notifikasi GlobeMart',
      importance: Importance.high,
    );

    // Transaction channel
    const AndroidNotificationChannel transactionChannel =
        AndroidNotificationChannel(
      'transaksi_channel',
      'Transaksi',
      description: 'Notifikasi transaksi berhasil',
      importance: Importance.high,
    );

    // Abandoned Cart channel
    const AndroidNotificationChannel cartChannel = AndroidNotificationChannel(
      'cart_channel',
      'Keranjang',
      description: 'Pengingat keranjang belum dibayar',
      importance: Importance.high,
    );

    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(generalChannel);
    await androidPlugin?.createNotificationChannel(transactionChannel);
    await androidPlugin?.createNotificationChannel(cartChannel);
  }

  // ============================================================
  // 1) SUCCESS PAYMENT NOTIFICATION
  // ============================================================
  static Future<void> showSuccess({
    required String title,
    required String body,
  }) async {
    const android = AndroidNotificationDetails(
      'transaksi_channel',
      'Transaksi',
      importance: Importance.high,
      priority: Priority.high,
    );

    await _plugin.show(
      DateTime.now().millisecond,
      title,
      body,
      const NotificationDetails(android: android),
    );
  }

  // ============================================================
  // 2) ABANDONED CART (24 JAM)
  // ============================================================
  static Future<void> showCartReminderNotification({
    required String title,
    required String body,
  }) async {
    const android = AndroidNotificationDetails(
      'cart_channel',
      'Keranjang',
      importance: Importance.high,
      priority: Priority.high,
    );

    await _plugin.show(
      DateTime.now().millisecond,
      title,
      body,
      const NotificationDetails(android: android),
    );
  }

  // ============================================================
  // 3) GENERAL NOTIFICATION
  // ============================================================
  static Future<void> showGeneral({
    required String title,
    required String body,
  }) async {
    const android = AndroidNotificationDetails(
      'general_channel',
      'General Notifications',
      importance: Importance.high,
      priority: Priority.high,
    );

    await _plugin.show(
      DateTime.now().millisecond,
      title,
      body,
      const NotificationDetails(android: android),
    );
  }
}
