import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'package:vistream/core/sponsorblock/sponsor_segment.dart';

class SponsorBlockService {
  static const _base = 'https://sponsor.ajay.app/api/skipSegments';
  static const _cats =
      '["sponsor","selfpromo","interaction","intro","outro","music_offtopic"]';

  Future<List<SponsorSegment>> getSegments(String videoId) async {
    final uri = Uri.parse('$_base?videoID=$videoId&categories=$_cats');
    final res = await http.get(uri);
    if (res.statusCode != 200) return [];
    final data = jsonDecode(res.body) as List<dynamic>;
    return data.map((e) {
      final seg = (e as Map<String, dynamic>)['segment'] as List<dynamic>;
      return SponsorSegment(
        start: (seg[0] as num).toDouble(),
        end: (seg[1] as num).toDouble(),
        category: e['category'] as String,
      );
    }).toList();
  }
}

final sponsorBlockServiceProvider =
    Provider<SponsorBlockService>((ref) => SponsorBlockService());
