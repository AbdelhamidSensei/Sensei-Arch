import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/features/download/application/download_controller.dart';

final downloadServiceProvider = Provider<DownloadService>((ref) {
  return DownloadService(ref);
});

class DownloadResult {
  const DownloadResult({required this.success, this.taskId, this.error});
  final bool success;
  final String? taskId;
  final String? error;
}

class DownloadService {
  DownloadService(this._ref);
  final Ref _ref;

  Future<DownloadResult> startDownload({
    required String url,
    required String filename,
  }) async {
    try {
      final id = await _ref
          .read(downloadControllerProvider.notifier)
          .start(url: url, filename: filename);
      return DownloadResult(success: true, taskId: id);
    } catch (e) {
      return DownloadResult(success: false, error: e.toString());
    }
  }
}
