// ═══════════════════════════════════════════════════════════════════
// FILE:     http_downloader.dart
// LAYER:    features / download / application
// PURPOSE:  Streaming HTTP downloader using package:http. We use this
//           instead of background_downloader because YouTube's signed
//           CDN URLs hang on background_downloader's WorkManager pipe
//           — the URL gets re-parsed and the connection stalls at 0 B.
//           Doing it in Dart keeps the URL byte-exact and lets us see
//           every chunk arriving.
// ═══════════════════════════════════════════════════════════════════

import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class DownloadCancelled implements Exception {
  const DownloadCancelled();
  @override
  String toString() => 'Download cancelled';
}

class DownloadCancelToken {
  bool _cancelled = false;
  http.Client? _client;
  bool get isCancelled => _cancelled;
  void cancel() {
    _cancelled = true;
    try {
      _client?.close();
    } catch (_) {}
  }
}

class HttpDownloader {
  // Chrome-on-Android UA — googlevideo.com gates on this.
  static const _ua =
      'Mozilla/5.0 (Linux; Android 13; SM-G998U1) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/123.0.0.0 Mobile Safari/537.36';

  /// Streams `url` to `filename` under app-documents/Vistream/, calling
  /// [onProgress] roughly every 64 KB. Returns the saved File on success.
  /// Throws [DownloadCancelled] if [cancelToken] is cancelled.
  Future<File> download({
    required String url,
    required String filename,
    required void Function(double progress, int received, int total)
        onProgress,
    DownloadCancelToken? cancelToken,
  }) async {
    final dir = await getApplicationDocumentsDirectory();
    final folder = Directory('${dir.path}/Vistream');
    if (!await folder.exists()) {
      await folder.create(recursive: true);
    }
    final file = File('${folder.path}/$filename');
    if (await file.exists()) {
      await file.delete();
    }

    final client = http.Client();
    cancelToken?._client = client;

    try {
      final req = http.Request('GET', Uri.parse(url));
      req.headers['User-Agent'] = _ua;
      req.headers['Accept'] = '*/*';
      // identity encoding avoids gzip-decoding pitfalls on huge video files.
      req.headers['Accept-Encoding'] = 'identity';
      // Asking for a range from byte 0 makes the server return the full
      // body PLUS a Content-Range header — which gives us a reliable total.
      req.headers['Range'] = 'bytes=0-';

      final response = await client.send(req);

      if (response.statusCode != 200 && response.statusCode != 206) {
        await file
            .delete()
            .catchError((_) => file); // best-effort cleanup
        throw HttpException(
          'HTTP ${response.statusCode}',
          uri: Uri.parse(url),
        );
      }

      // Prefer Content-Range total (server's authoritative size for the
      // ranged response). Fall back to Content-Length.
      int total = 0;
      final cr = response.headers['content-range'];
      if (cr != null) {
        final m = RegExp(r'/(\d+)$').firstMatch(cr);
        if (m != null) total = int.tryParse(m.group(1)!) ?? 0;
      }
      total = total == 0 ? (response.contentLength ?? 0) : total;

      final sink = file.openWrite();
      int received = 0;
      int sinceLastReport = 0;

      try {
        await for (final chunk in response.stream) {
          if (cancelToken?.isCancelled ?? false) {
            throw const DownloadCancelled();
          }
          sink.add(chunk);
          received += chunk.length;
          sinceLastReport += chunk.length;
          if (sinceLastReport >= 64 * 1024) {
            sinceLastReport = 0;
            final progress = total > 0 ? received / total : 0.0;
            onProgress(progress, received, total);
          }
        }
        // Final tick at 100%.
        onProgress(1.0, received, total == 0 ? received : total);
      } finally {
        await sink.flush();
        await sink.close();
      }

      if (cancelToken?.isCancelled ?? false) {
        await file.delete().catchError((_) => file);
        throw const DownloadCancelled();
      }

      return file;
    } finally {
      client.close();
    }
  }
}
