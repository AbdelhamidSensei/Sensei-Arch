import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sensei/core/domain/domain_error.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';
import 'package:sensei/features/newsletters/domain/usecase/get_newsletters_use_case.dart';
import 'package:sensei/features/newsletters/presentation/list/newsletters_list_view_model.dart';

class MockGetNewslettersUseCase extends Mock
    implements GetNewslettersUseCase {}

class MockAppLogger extends Mock implements AppLogger {}

void main() {
  late NewslettersListViewModel viewModel;
  late MockGetNewslettersUseCase mockUseCase;
  late MockAppLogger mockLogger;

  final testItems = [
    Newsletter(
      id: 1,
      title: 'Test Newsletter',
      excerpt: 'Excerpt',
      body: 'Body',
      heroImageUrl: 'https://example.com/img.jpg',
      authorName: 'Author',
      authorAvatarUrl: 'https://example.com/avatar.jpg',
      publishedAt: DateTime(2026, 1, 1),
      category: 'News',
      readTimeMinutes: 3,
      likes: 10,
    ),
  ];

  setUp(() {
    mockUseCase = MockGetNewslettersUseCase();
    mockLogger = MockAppLogger();
  });

  tearDown(() {
    viewModel.dispose();
  });

  test('loads newsletters: loading → success', () async {
    when(() => mockUseCase.call(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer(
      (_) => Stream.fromIterable([
        Resource.loading(),
        Resource.success(testItems),
      ]),
    );

    viewModel = NewslettersListViewModel(
      getNewslettersUseCase: mockUseCase,
      logger: mockLogger,
    );

    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(viewModel.state.isLoading, isFalse);
    expect(viewModel.state.items, equals(testItems));
    expect(viewModel.state.errorMessage, isNull);
  });

  test('shows error when use case emits error', () async {
    when(() => mockUseCase.call(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer(
      (_) => Stream.fromIterable([
        Resource.loading(),
        Resource.error(const NetworkError()),
      ]),
    );

    viewModel = NewslettersListViewModel(
      getNewslettersUseCase: mockUseCase,
      logger: mockLogger,
    );

    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(viewModel.state.isLoading, isFalse);
    expect(viewModel.state.errorMessage, isNotNull);
    expect(viewModel.state.items, isEmpty);
  });

  test('refresh() re-invokes the use case', () async {
    var callCount = 0;
    when(() => mockUseCase.call(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer((_) {
      callCount++;
      return Stream.fromIterable([Resource.success(testItems)]);
    });

    viewModel = NewslettersListViewModel(
      getNewslettersUseCase: mockUseCase,
      logger: mockLogger,
    );

    await Future<void>.delayed(const Duration(milliseconds: 50));
    viewModel.refresh();
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(callCount, equals(2));
  });
}
