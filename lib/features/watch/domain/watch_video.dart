class WatchVideo {
  const WatchVideo({
    required this.id,
    required this.title,
    required this.author,
    required this.thumbnailUrl,
    required this.streamUrl,
    required this.duration,
    required this.videoWidth,
    required this.videoHeight,
  });

  final String id;
  final String title;
  final String author;
  final String thumbnailUrl;
  final String streamUrl;
  final Duration? duration;
  final int videoWidth;
  final int videoHeight;

  double get aspectRatio =>
      videoHeight == 0 ? 16 / 9 : videoWidth / videoHeight;
}
