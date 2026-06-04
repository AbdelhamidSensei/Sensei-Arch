import 'package:youtube_explode_dart/youtube_explode_dart.dart' as yt;
import 'package:vistream/features/feed/domain/video_summary.dart';

VideoSummary mapVideoToSummary(yt.Video v) {
  return VideoSummary(
    id: v.id.value,
    title: v.title,
    author: v.author,
    thumbnailUrl: v.thumbnails.mediumResUrl,
    duration: v.duration,
    viewCount: v.engagement.viewCount,
  );
}
