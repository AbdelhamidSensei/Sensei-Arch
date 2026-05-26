import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:sensei/core/domain/domain_error.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/events/domain/model/event.dart';
import 'package:sensei/features/events/domain/usecase/get_events_use_case.dart';
import 'package:sensei/features/events/presentation/list/events_list_view_model.dart';

class MockGetEventsUseCase extends Mock implements GetEventsUseCase {}

class MockAppLogger extends Mock implements AppLogger {}

void main() {
  late EventsListViewModel viewModel;
  late MockGetEventsUseCase mockUseCase;
  late MockAppLogger mockLogger;

  final testItems = [
    Event(
      id: 1,
      title: 'Q1 Town Hall',
      description: 'Join the town hall meeting.',
      location: 'IDH HQ',
      startsAt: DateTime(2026, 6, 15, 10),
      endsAt: DateTime(2026, 6, 15, 12),
      heroImageUrl: 'https://example.com/img.jpg',
      attendeesCount: 100,
      capacity: 500,
      category: 'Meeting',
    ),
  ];

  setUp(() {
    mockUseCase = MockGetEventsUseCase();
    mockLogger = MockAppLogger();
  });

  tearDown(() {
    viewModel.dispose();
  });

  test('loads events: loading -> success', () async {
    when(() => mockUseCase.call(page: any(named: 'page'), limit: any(named: 'limit')))
        .thenAnswer(
      (_) => Stream.fromIterable([
        Resource.loading(),
        Resource.success(testItems),
      ]),
    );

    viewModel = EventsListViewModel(
      getEventsUseCase: mockUseCase,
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

    viewModel = EventsListViewModel(
      getEventsUseCase: mockUseCase,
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

    viewModel = EventsListViewModel(
      getEventsUseCase: mockUseCase,
      logger: mockLogger,
    );

    await Future<void>.delayed(const Duration(milliseconds: 50));
    viewModel.refresh();
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(callCount, equals(2));
  });
}
