// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mood_history_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$MoodHistoryUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  List<MoodEntry> get entries => throw _privateConstructorUsedError;
  double get averageMood => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of MoodHistoryUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MoodHistoryUiStateCopyWith<MoodHistoryUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MoodHistoryUiStateCopyWith<$Res> {
  factory $MoodHistoryUiStateCopyWith(
    MoodHistoryUiState value,
    $Res Function(MoodHistoryUiState) then,
  ) = _$MoodHistoryUiStateCopyWithImpl<$Res, MoodHistoryUiState>;
  @useResult
  $Res call({
    bool isLoading,
    List<MoodEntry> entries,
    double averageMood,
    String? errorMessage,
  });
}

/// @nodoc
class _$MoodHistoryUiStateCopyWithImpl<$Res, $Val extends MoodHistoryUiState>
    implements $MoodHistoryUiStateCopyWith<$Res> {
  _$MoodHistoryUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MoodHistoryUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? entries = null,
    Object? averageMood = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<MoodEntry>,
            averageMood: null == averageMood
                ? _value.averageMood
                : averageMood // ignore: cast_nullable_to_non_nullable
                      as double,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MoodHistoryUiStateImplCopyWith<$Res>
    implements $MoodHistoryUiStateCopyWith<$Res> {
  factory _$$MoodHistoryUiStateImplCopyWith(
    _$MoodHistoryUiStateImpl value,
    $Res Function(_$MoodHistoryUiStateImpl) then,
  ) = __$$MoodHistoryUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isLoading,
    List<MoodEntry> entries,
    double averageMood,
    String? errorMessage,
  });
}

/// @nodoc
class __$$MoodHistoryUiStateImplCopyWithImpl<$Res>
    extends _$MoodHistoryUiStateCopyWithImpl<$Res, _$MoodHistoryUiStateImpl>
    implements _$$MoodHistoryUiStateImplCopyWith<$Res> {
  __$$MoodHistoryUiStateImplCopyWithImpl(
    _$MoodHistoryUiStateImpl _value,
    $Res Function(_$MoodHistoryUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MoodHistoryUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? entries = null,
    Object? averageMood = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$MoodHistoryUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<MoodEntry>,
        averageMood: null == averageMood
            ? _value.averageMood
            : averageMood // ignore: cast_nullable_to_non_nullable
                  as double,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$MoodHistoryUiStateImpl implements _MoodHistoryUiState {
  const _$MoodHistoryUiStateImpl({
    this.isLoading = false,
    final List<MoodEntry> entries = const <MoodEntry>[],
    this.averageMood = 0.0,
    this.errorMessage,
  }) : _entries = entries;

  @override
  @JsonKey()
  final bool isLoading;
  final List<MoodEntry> _entries;
  @override
  @JsonKey()
  List<MoodEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  @JsonKey()
  final double averageMood;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'MoodHistoryUiState(isLoading: $isLoading, entries: $entries, averageMood: $averageMood, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MoodHistoryUiStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.averageMood, averageMood) ||
                other.averageMood == averageMood) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isLoading,
    const DeepCollectionEquality().hash(_entries),
    averageMood,
    errorMessage,
  );

  /// Create a copy of MoodHistoryUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MoodHistoryUiStateImplCopyWith<_$MoodHistoryUiStateImpl> get copyWith =>
      __$$MoodHistoryUiStateImplCopyWithImpl<_$MoodHistoryUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _MoodHistoryUiState implements MoodHistoryUiState {
  const factory _MoodHistoryUiState({
    final bool isLoading,
    final List<MoodEntry> entries,
    final double averageMood,
    final String? errorMessage,
  }) = _$MoodHistoryUiStateImpl;

  @override
  bool get isLoading;
  @override
  List<MoodEntry> get entries;
  @override
  double get averageMood;
  @override
  String? get errorMessage;

  /// Create a copy of MoodHistoryUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MoodHistoryUiStateImplCopyWith<_$MoodHistoryUiStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
