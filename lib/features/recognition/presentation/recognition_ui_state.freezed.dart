// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recognition_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$RecognitionUiState {
  bool get isLoading => throw _privateConstructorUsedError;
  List<TopPerformer> get performers => throw _privateConstructorUsedError;
  List<ShoutOut> get shoutOuts => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of RecognitionUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecognitionUiStateCopyWith<RecognitionUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecognitionUiStateCopyWith<$Res> {
  factory $RecognitionUiStateCopyWith(
    RecognitionUiState value,
    $Res Function(RecognitionUiState) then,
  ) = _$RecognitionUiStateCopyWithImpl<$Res, RecognitionUiState>;
  @useResult
  $Res call({
    bool isLoading,
    List<TopPerformer> performers,
    List<ShoutOut> shoutOuts,
    String? errorMessage,
  });
}

/// @nodoc
class _$RecognitionUiStateCopyWithImpl<$Res, $Val extends RecognitionUiState>
    implements $RecognitionUiStateCopyWith<$Res> {
  _$RecognitionUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecognitionUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? performers = null,
    Object? shoutOuts = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            isLoading: null == isLoading
                ? _value.isLoading
                : isLoading // ignore: cast_nullable_to_non_nullable
                      as bool,
            performers: null == performers
                ? _value.performers
                : performers // ignore: cast_nullable_to_non_nullable
                      as List<TopPerformer>,
            shoutOuts: null == shoutOuts
                ? _value.shoutOuts
                : shoutOuts // ignore: cast_nullable_to_non_nullable
                      as List<ShoutOut>,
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
abstract class _$$RecognitionUiStateImplCopyWith<$Res>
    implements $RecognitionUiStateCopyWith<$Res> {
  factory _$$RecognitionUiStateImplCopyWith(
    _$RecognitionUiStateImpl value,
    $Res Function(_$RecognitionUiStateImpl) then,
  ) = __$$RecognitionUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool isLoading,
    List<TopPerformer> performers,
    List<ShoutOut> shoutOuts,
    String? errorMessage,
  });
}

/// @nodoc
class __$$RecognitionUiStateImplCopyWithImpl<$Res>
    extends _$RecognitionUiStateCopyWithImpl<$Res, _$RecognitionUiStateImpl>
    implements _$$RecognitionUiStateImplCopyWith<$Res> {
  __$$RecognitionUiStateImplCopyWithImpl(
    _$RecognitionUiStateImpl _value,
    $Res Function(_$RecognitionUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecognitionUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? performers = null,
    Object? shoutOuts = null,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$RecognitionUiStateImpl(
        isLoading: null == isLoading
            ? _value.isLoading
            : isLoading // ignore: cast_nullable_to_non_nullable
                  as bool,
        performers: null == performers
            ? _value._performers
            : performers // ignore: cast_nullable_to_non_nullable
                  as List<TopPerformer>,
        shoutOuts: null == shoutOuts
            ? _value._shoutOuts
            : shoutOuts // ignore: cast_nullable_to_non_nullable
                  as List<ShoutOut>,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$RecognitionUiStateImpl implements _RecognitionUiState {
  const _$RecognitionUiStateImpl({
    this.isLoading = false,
    final List<TopPerformer> performers = const <TopPerformer>[],
    final List<ShoutOut> shoutOuts = const <ShoutOut>[],
    this.errorMessage,
  }) : _performers = performers,
       _shoutOuts = shoutOuts;

  @override
  @JsonKey()
  final bool isLoading;
  final List<TopPerformer> _performers;
  @override
  @JsonKey()
  List<TopPerformer> get performers {
    if (_performers is EqualUnmodifiableListView) return _performers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_performers);
  }

  final List<ShoutOut> _shoutOuts;
  @override
  @JsonKey()
  List<ShoutOut> get shoutOuts {
    if (_shoutOuts is EqualUnmodifiableListView) return _shoutOuts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_shoutOuts);
  }

  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'RecognitionUiState(isLoading: $isLoading, performers: $performers, shoutOuts: $shoutOuts, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecognitionUiStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            const DeepCollectionEquality().equals(
              other._performers,
              _performers,
            ) &&
            const DeepCollectionEquality().equals(
              other._shoutOuts,
              _shoutOuts,
            ) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isLoading,
    const DeepCollectionEquality().hash(_performers),
    const DeepCollectionEquality().hash(_shoutOuts),
    errorMessage,
  );

  /// Create a copy of RecognitionUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecognitionUiStateImplCopyWith<_$RecognitionUiStateImpl> get copyWith =>
      __$$RecognitionUiStateImplCopyWithImpl<_$RecognitionUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _RecognitionUiState implements RecognitionUiState {
  const factory _RecognitionUiState({
    final bool isLoading,
    final List<TopPerformer> performers,
    final List<ShoutOut> shoutOuts,
    final String? errorMessage,
  }) = _$RecognitionUiStateImpl;

  @override
  bool get isLoading;
  @override
  List<TopPerformer> get performers;
  @override
  List<ShoutOut> get shoutOuts;
  @override
  String? get errorMessage;

  /// Create a copy of RecognitionUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecognitionUiStateImplCopyWith<_$RecognitionUiStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
