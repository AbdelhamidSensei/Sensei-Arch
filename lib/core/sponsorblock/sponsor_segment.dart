class SponsorSegment {
  const SponsorSegment({
    required this.start,
    required this.end,
    required this.category,
  });

  final double start; // seconds
  final double end; // seconds
  final String category;

  /// The segment active at [t] seconds, or null. The last 0.4s is treated as
  /// already past so the auto-skip seek doesn't re-trigger on the same frame.
  static SponsorSegment? activeAt(List<SponsorSegment> segs, double t) {
    for (final s in segs) {
      if (t >= s.start && t < s.end - 0.4) return s;
    }
    return null;
  }
}
