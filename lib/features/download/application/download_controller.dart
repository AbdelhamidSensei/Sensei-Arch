// ═══════════════════════════════════════════════════════════════════
// FILE:     download_controller.dart
// LAYER:    features / download / application
// PURPOSE:  Single source of truth for downloads. Drives HttpDownloader
//           for the actual transfer, DownloadNotifier for the system
//           progress notification, and persists history to prefs.
// ═══════════════════════════════════════════════════════════════════

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:vistream/features/download/application/download_notifier.dart';
import 'package:vistream/features/download/application/http_downloader.dart';
import 'package:vistream/features/download/domain/download_entry.dart';

final downloadControllerProvider =
    StateNotifierProvider<DownloadController, List<DownloadEntry>>((ref) {
  final c = DownloadController();
  ref.onDispose(c._dispose);
  return c;
});

class DownloadController extends StateNotifier<List<DownloadEntry>> {
  DownloadController() : super(const []) {
    _restore();
    DownloadNotifier.instance.init();
  }

  static const _kPrefsKey = 'download_history_v1';
  final _downloader = HttpDownloader();
  final _tokens = <String, DownloadCancelToken>{};

  void _dispose() {
    for (final t in _tokens.values) {
      t.cancel();
    }
  }

  Future<void> _restore() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_kPrefsKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final list = DownloadEntry.decodeList(raw);
      // Anything previously "running" is dead now — flip to failed.
      state = [
        for (final e in list)
          e.isActive
              ? e.copyWith(
                  status: DownloadStatus.failed,
                  errorMessage: 'Interrupted')
              : e,
      ];
    } catch (_) {/* corrupted prefs, ignore */}
  }

  Future<void> _persist() async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_kPrefsKey, DownloadEntry.encodeList(state));
  }

  /// Starts a download. Returns the generated taskId.
  Future<String> start({
    required String url,
    required String filename,
  }) async {
    final taskId = DateTime.now().microsecondsSinceEpoch.toString();
    final entry = DownloadEntry(
      taskId: taskId,
      filename: filename,
      url: url,
      status: DownloadStatus.running,
      progress: 0,
      createdAtMs: DateTime.now().millisecondsSinceEpoch,
    );
    state = [entry, ...state];
    _persist();

    final token = DownloadCancelToken();
    _tokens[taskId] = token;

    // Fire-and-forget; UI updates via state changes.
    unawaited(_run(taskId, url, filename, token));

    return taskId;
  }

  Future<void> _run(
    String taskId,
    String url,
    String filename,
    DownloadCancelToken token,
  ) async {
    final notifId = _notifIdFor(taskId);

    try {
      await DownloadNotifier.instance.showProgress(
        taskId: notifId,
        filename: filename,
        progress: 0,
      );

      final file = await _downloader.download(
        url: url,
        filename: filename,
        cancelToken: token,
        onProgress: (progress, received, total) {
          final i = state.indexWhere((e) => e.taskId == taskId);
          if (i == -1) return;
          state = [
            ...state.sublist(0, i),
            state[i].copyWith(
              progress: progress,
              status: DownloadStatus.running,
            ),
            ...state.sublist(i + 1),
          ];
          _persist();
          DownloadNotifier.instance.showProgress(
            taskId: notifId,
            filename: filename,
            progress: progress,
          );
        },
      );

      final i = state.indexWhere((e) => e.taskId == taskId);
      if (i != -1) {
        state = [
          ...state.sublist(0, i),
          state[i].copyWith(
            status: DownloadStatus.completed,
            progress: 1,
            filePath: file.path,
          ),
          ...state.sublist(i + 1),
        ];
        _persist();
      }
      await DownloadNotifier.instance
          .showComplete(taskId: notifId, filename: filename);
    } on DownloadCancelled {
      final i = state.indexWhere((e) => e.taskId == taskId);
      if (i != -1) {
        state = [
          ...state.sublist(0, i),
          state[i].copyWith(status: DownloadStatus.canceled),
          ...state.sublist(i + 1),
        ];
        _persist();
      }
      await DownloadNotifier.instance.cancel(notifId);
    } catch (e) {
      final msg = e.toString();
      final i = state.indexWhere((e) => e.taskId == taskId);
      if (i != -1) {
        state = [
          ...state.sublist(0, i),
          state[i].copyWith(
            status: DownloadStatus.failed,
            errorMessage: msg,
          ),
          ...state.sublist(i + 1),
        ];
        _persist();
      }
      await DownloadNotifier.instance
          .showFailed(taskId: notifId, filename: filename, error: msg);
    } finally {
      _tokens.remove(taskId);
    }
  }

  int _notifIdFor(String taskId) =>
      taskId.hashCode & 0x7FFFFFFF; // positive 31-bit int

  Future<void> cancel(String taskId) async {
    _tokens[taskId]?.cancel();
  }

  Future<void> pause(String taskId) async {
    // True pause/resume isn't implemented in the http path — cancel
    // the in-flight request; the user can Retry from history.
    await cancel(taskId);
  }

  Future<void> resume(String taskId) async {
    await retry(taskId);
  }

  Future<void> remove(String taskId) async {
    state = [for (final e in state) if (e.taskId != taskId) e];
    await _persist();
  }

  Future<void> clearCompleted() async {
    state = [for (final e in state) if (e.isActive) e];
    await _persist();
  }

  /// Re-enqueues a failed/canceled task with a new id.
  Future<String?> retry(String taskId) async {
    final e = state.firstWhere(
      (x) => x.taskId == taskId,
      orElse: () => throw StateError('no task $taskId'),
    );
    state = [for (final x in state) if (x.taskId != taskId) x];
    await _persist();
    return start(url: e.url, filename: e.filename);
  }
}
