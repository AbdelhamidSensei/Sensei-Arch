import 'package:flutter_test/flutter_test.dart';
import 'package:vistream/core/result/resource.dart';

void main() {
  test('Resource pattern-matches each state', () {
    String describe(Resource<int> r) => switch (r) {
          ResourceLoading() => 'loading',
          ResourceData(:final data) => 'data:$data',
          ResourceError(:final message) => 'err:$message',
        };

    expect(describe(const ResourceLoading()), 'loading');
    expect(describe(const ResourceData(5)), 'data:5');
    expect(describe(const ResourceError('boom')), 'err:boom');
  });
}
