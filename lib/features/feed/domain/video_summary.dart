/// Lightweight model for list cards (feed + search results).
class VideoSummary {
  const VideoSummary({
    required this.id,
    required this.title,
    required this.author,
    required this.thumbnailUrl,
    required this.duration,
    required this.viewCount,
  });

  final String id;
  final String title;
  final String author;
  final String thumbnailUrl;
  final Duration? duration;
  final int? viewCount;

  String get durationLabel => formatDuration(duration);
  String get viewsLabel => viewCount == null ? '' : formatViews(viewCount!);

  static String formatDuration(Duration? d) {
    if (d == null) return '';
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    final ss = s.toString().padLeft(2, '0');
    if (h > 0) return '$h:${m.toString().padLeft(2, '0')}:$ss';
    return '$m:$ss';
  }

  static String formatViews(int v) {
    if (v >= 1000000) {
      final m = (v / 1000000);
      return '${m.toStringAsFixed(m >= 10 ? 0 : 1)}M views';
    }
    if (v >= 1000) {
      return '${(v / 1000).round()}K views';
    }
    return '$v views';
  }
}
