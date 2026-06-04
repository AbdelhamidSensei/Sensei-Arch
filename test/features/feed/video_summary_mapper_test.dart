import 'package:flutter_test/flutter_test.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';

void main() {
  test('formats duration as h:mm:ss / m:ss', () {
    expect(VideoSummary.formatDuration(const Duration(seconds: 75)), '1:15');
    expect(
      VideoSummary.formatDuration(const Duration(hours: 1, minutes: 2, seconds: 5)),
      '1:02:05',
    );
    expect(VideoSummary.formatDuration(null), '');
  });

  test('formats view counts compactly', () {
    expect(VideoSummary.formatViews(729000), '729K views');
    expect(VideoSummary.formatViews(2100000), '2.1M views');
    expect(VideoSummary.formatViews(950), '950 views');
  });
}
