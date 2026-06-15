import 'dart:convert';

enum DownloadStatus { enqueued, running, paused, completed, failed, canceled }

class DownloadEntry {
  const DownloadEntry({
    required this.taskId,
    required this.filename,
    required this.url,
    required this.status,
    required this.progress,
    required this.createdAtMs,
    this.filePath,
    this.errorMessage,
  });

  final String taskId;
  final String filename;
  final String url;
  final DownloadStatus status;
  final double progress; // 0.0 — 1.0
  final int createdAtMs;
  final String? filePath;
  final String? errorMessage;

  bool get isActive =>
      status == DownloadStatus.enqueued ||
      status == DownloadStatus.running ||
      status == DownloadStatus.paused;

  DownloadEntry copyWith({
    DownloadStatus? status,
    double? progress,
    String? filePath,
    String? errorMessage,
  }) =>
      DownloadEntry(
        taskId: taskId,
        filename: filename,
        url: url,
        status: status ?? this.status,
        progress: progress ?? this.progress,
        createdAtMs: createdAtMs,
        filePath: filePath ?? this.filePath,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  Map<String, dynamic> toJson() => {
        'taskId': taskId,
        'filename': filename,
        'url': url,
        'status': status.name,
        'progress': progress,
        'createdAtMs': createdAtMs,
        'filePath': filePath,
        'errorMessage': errorMessage,
      };

  factory DownloadEntry.fromJson(Map<String, dynamic> j) => DownloadEntry(
        taskId: j['taskId'] as String,
        filename: j['filename'] as String,
        url: j['url'] as String,
        status: DownloadStatus.values
            .firstWhere((s) => s.name == j['status'],
                orElse: () => DownloadStatus.failed),
        progress: (j['progress'] as num?)?.toDouble() ?? 0,
        createdAtMs: j['createdAtMs'] as int,
        filePath: j['filePath'] as String?,
        errorMessage: j['errorMessage'] as String?,
      );

  static String encodeList(List<DownloadEntry> xs) =>
      jsonEncode(xs.map((e) => e.toJson()).toList());

  static List<DownloadEntry> decodeList(String raw) {
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => DownloadEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
