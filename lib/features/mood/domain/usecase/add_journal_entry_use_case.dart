import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/mood/domain/repository/mood_repository.dart';

/// Adds a journal reflection entry.
class AddJournalEntryUseCase {
  AddJournalEntryUseCase({required MoodRepository repository, required AppLogger logger})
      : _repository = repository,
        _logger = logger;

  final MoodRepository _repository;
  final AppLogger _logger;

  Future<void> call({required String text, required String prompt}) {
    _logger.d('AddJournalEntryUseCase invoked', useCase: 'AddJournalEntryUseCase');
    return _repository.addJournalEntry(text: text, prompt: prompt);
  }
}
