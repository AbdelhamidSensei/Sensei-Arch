// ═══════════════════════════════════════════════════════════════════
// FILE:     download_notifier.dart
// LAYER:    features / download / application
// PURPOSE:  Thin wrapper around flutter_local_notifications that shows
//           and updates an Android download progress notification.
//           Each download gets a stable numeric notification id so
//           progress updates replace the previous notification rather
//           than stacking.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class DownloadNotifier {
  DownloadNotifier._();
  static final instance = DownloadNotifier._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialised = false;

  static const _channelId = 'vistream_downloads';
  static const _channelName = 'Vistream downloads';
  static const _channelDesc = 'Download progress and completion';

  Future<void> init() async {
    if (_initialised) return;
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin.initialize(
      const InitializationSettings(android: android),
    );

    // Use low importance so it doesn't ping/vibrate every tick.
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelId,
        _channelName,
        description: _channelDesc,
        importance: Importance.low,
      ),
    );
    // Android 13+ runtime permission.
    await androidPlugin?.requestNotificationsPermission();

    _initialised = true;
  }

  /// Updates (or creates) the progress notification for [taskId].
  Future<void> showProgress({
    required int taskId,
    required String filename,
    required double progress,
  }) async {
    await init();
    final pct = (progress.clamp(0, 1) * 100).round();
    final details = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.low,
      priority: Priority.low,
      showProgress: true,
      maxProgress: 100,
      progress: pct,
      indeterminate: progress <= 0,
      onlyAlertOnce: true,
      ongoing: true,
      autoCancel: false,
    );
    await _plugin.show(
      taskId,
      'Downloading',
      '$filename · $pct%',
      NotificationDetails(android: details),
    );
  }

  Future<void> showComplete({
    required int taskId,
    required String filename,
  }) async {
    await init();
    const details = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      ongoing: false,
      autoCancel: true,
    );
    await _plugin.show(
      taskId,
      'Download complete',
      '$filename saved',
      const NotificationDetails(android: details),
    );
  }

  Future<void> showFailed({
    required int taskId,
    required String filename,
    required String error,
  }) async {
    await init();
    const details = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
      ongoing: false,
      autoCancel: true,
    );
    await _plugin.show(
      taskId,
      'Download failed',
      '$filename · $error',
      const NotificationDetails(android: details),
    );
  }

  Future<void> cancel(int taskId) => _plugin.cancel(taskId);
}
