import 'package:flutter_test/flutter_test.dart';
import 'package:vistream/core/sponsorblock/sponsor_segment.dart';

void main() {
  final segs = [
    const SponsorSegment(start: 10, end: 20, category: 'sponsor'),
    const SponsorSegment(start: 50, end: 55, category: 'intro'),
  ];

  test('finds the segment containing a timestamp', () {
    expect(SponsorSegment.activeAt(segs, 12)?.category, 'sponsor');
    expect(SponsorSegment.activeAt(segs, 52)?.category, 'intro');
  });

  test('returns null outside any segment', () {
    expect(SponsorSegment.activeAt(segs, 5), isNull);
    expect(SponsorSegment.activeAt(segs, 30), isNull);
  });

  test('treats the last 0.4s as already past (avoids seek loop)', () {
    expect(SponsorSegment.activeAt(segs, 19.9), isNull);
  });
}
