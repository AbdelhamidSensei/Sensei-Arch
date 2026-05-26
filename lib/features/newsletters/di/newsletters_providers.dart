// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletters_providers.dart
// LAYER:    features/newsletters/di
// PURPOSE:  Riverpod providers for the newsletters feature.
//
// PLAIN ENGLISH:
//   Wiring diagram for newsletters: API, DAO, Repository, UseCases,
//   ViewModels. Mirrors users_providers.dart exactly.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/newsletters/data/local/dao/newsletters_dao.dart';
import 'package:sensei/features/newsletters/data/remote/api/newsletters_api.dart';
import 'package:sensei/features/newsletters/data/repository/newsletters_repository_impl.dart';
import 'package:sensei/features/newsletters/domain/repository/newsletters_repository.dart';
import 'package:sensei/features/newsletters/domain/usecase/get_newsletter_by_id_use_case.dart';
import 'package:sensei/features/newsletters/domain/usecase/get_newsletters_use_case.dart';
import 'package:sensei/features/newsletters/presentation/detail/newsletter_detail_ui_state.dart';
import 'package:sensei/features/newsletters/presentation/detail/newsletter_detail_view_model.dart';
import 'package:sensei/features/newsletters/presentation/list/newsletters_list_ui_state.dart';
import 'package:sensei/features/newsletters/presentation/list/newsletters_list_view_model.dart';

// ── DAO ──────────────────────────────────────────────────────────
final newslettersDaoProvider = Provider<NewslettersDao>((ref) {
  return NewslettersDao(ref.watch(appDatabaseProvider));
});

// ── API ──────────────────────────────────────────────────────────
final newslettersApiProvider = Provider<NewslettersApi>((ref) {
  return NewslettersApi(dio: ref.watch(dioProvider));
});

// ── Repository ───────────────────────────────────────────────────
final newslettersRepositoryProvider = Provider<NewslettersRepository>((ref) {
  return NewslettersRepositoryImpl(
    api: ref.watch(newslettersApiProvider),
    dao: ref.watch(newslettersDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Use Cases ────────────────────────────────────────────────────
final getNewslettersUseCaseProvider = Provider<GetNewslettersUseCase>((ref) {
  return GetNewslettersUseCase(
    repository: ref.watch(newslettersRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final getNewsletterByIdUseCaseProvider = Provider<GetNewsletterByIdUseCase>((ref) {
  return GetNewsletterByIdUseCase(
    repository: ref.watch(newslettersRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── ViewModels ───────────────────────────────────────────────────
final newslettersListViewModelProvider = StateNotifierProvider.autoDispose<
    NewslettersListViewModel, NewslettersListUiState>(
  (ref) {
    return NewslettersListViewModel(
      getNewslettersUseCase: ref.watch(getNewslettersUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);

final newsletterDetailViewModelProvider = StateNotifierProvider.autoDispose
    .family<NewsletterDetailViewModel, NewsletterDetailUiState, int>(
  (ref, id) {
    return NewsletterDetailViewModel(
      newsletterId: id,
      getNewsletterByIdUseCase: ref.watch(getNewsletterByIdUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
