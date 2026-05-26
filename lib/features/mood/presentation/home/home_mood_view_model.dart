import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/mood/domain/repository/mood_repository.dart';
import 'package:sensei/features/mood/domain/usecase/add_journal_entry_use_case.dart';
import 'package:sensei/features/mood/domain/usecase/log_mood_use_case.dart';
import 'package:sensei/features/mood/presentation/home/home_mood_ui_state.dart';

/// ViewModel for the mood + journal section on the home screen.
class HomeMoodViewModel extends BaseViewModel<HomeMoodUiState> {
  HomeMoodViewModel({
    required LogMoodUseCase logMoodUseCase,
    required AddJournalEntryUseCase addJournalEntryUseCase,
    required MoodRepository moodRepository,
    required AppLogger logger,
  })  : _logMoodUseCase = logMoodUseCase,
        _addJournalEntryUseCase = addJournalEntryUseCase,
        _moodRepository = moodRepository,
        super(const HomeMoodUiState(), logger: logger) {
    _loadTodaysMood();
  }

  final LogMoodUseCase _logMoodUseCase;
  final AddJournalEntryUseCase _addJournalEntryUseCase;
  final MoodRepository _moodRepository;

  Future<void> _loadTodaysMood() async {
    final value = await _moodRepository.getTodaysMood();
    if (value != null) {
      emit(state.copyWith(todaysMood: value), reason: 'Today\'s mood loaded');
    }
  }

  Future<void> logMood(int value) async {
    emit(state.copyWith(isSaving: true), reason: 'Saving mood');
    await _logMoodUseCase.call(value: value);
    emit(state.copyWith(todaysMood: value, isSaving: false), reason: 'Mood saved');
  }

  Future<void> addJournalEntry({required String text, required String prompt}) async {
    emit(state.copyWith(isSaving: true), reason: 'Saving journal');
    await _addJournalEntryUseCase.call(text: text, prompt: prompt);
    emit(state.copyWith(isSaving: false), reason: 'Journal saved');
  }
}
