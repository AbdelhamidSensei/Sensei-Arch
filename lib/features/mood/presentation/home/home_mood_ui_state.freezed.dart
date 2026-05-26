// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_mood_ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$HomeMoodUiState {
  int? get todaysMood => throw _privateConstructorUsedError;
  bool get isSaving => throw _privateConstructorUsedError;

  /// Create a copy of HomeMoodUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeMoodUiStateCopyWith<HomeMoodUiState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeMoodUiStateCopyWith<$Res> {
  factory $HomeMoodUiStateCopyWith(
    HomeMoodUiState value,
    $Res Function(HomeMoodUiState) then,
  ) = _$HomeMoodUiStateCopyWithImpl<$Res, HomeMoodUiState>;
  @useResult
  $Res call({int? todaysMood, bool isSaving});
}

/// @nodoc
class _$HomeMoodUiStateCopyWithImpl<$Res, $Val extends HomeMoodUiState>
    implements $HomeMoodUiStateCopyWith<$Res> {
  _$HomeMoodUiStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeMoodUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? todaysMood = freezed, Object? isSaving = null}) {
    return _then(
      _value.copyWith(
            todaysMood: freezed == todaysMood
                ? _value.todaysMood
                : todaysMood // ignore: cast_nullable_to_non_nullable
                      as int?,
            isSaving: null == isSaving
                ? _value.isSaving
                : isSaving // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HomeMoodUiStateImplCopyWith<$Res>
    implements $HomeMoodUiStateCopyWith<$Res> {
  factory _$$HomeMoodUiStateImplCopyWith(
    _$HomeMoodUiStateImpl value,
    $Res Function(_$HomeMoodUiStateImpl) then,
  ) = __$$HomeMoodUiStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? todaysMood, bool isSaving});
}

/// @nodoc
class __$$HomeMoodUiStateImplCopyWithImpl<$Res>
    extends _$HomeMoodUiStateCopyWithImpl<$Res, _$HomeMoodUiStateImpl>
    implements _$$HomeMoodUiStateImplCopyWith<$Res> {
  __$$HomeMoodUiStateImplCopyWithImpl(
    _$HomeMoodUiStateImpl _value,
    $Res Function(_$HomeMoodUiStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeMoodUiState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? todaysMood = freezed, Object? isSaving = null}) {
    return _then(
      _$HomeMoodUiStateImpl(
        todaysMood: freezed == todaysMood
            ? _value.todaysMood
            : todaysMood // ignore: cast_nullable_to_non_nullable
                  as int?,
        isSaving: null == isSaving
            ? _value.isSaving
            : isSaving // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$HomeMoodUiStateImpl implements _HomeMoodUiState {
  const _$HomeMoodUiStateImpl({this.todaysMood, this.isSaving = false});

  @override
  final int? todaysMood;
  @override
  @JsonKey()
  final bool isSaving;

  @override
  String toString() {
    return 'HomeMoodUiState(todaysMood: $todaysMood, isSaving: $isSaving)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeMoodUiStateImpl &&
            (identical(other.todaysMood, todaysMood) ||
                other.todaysMood == todaysMood) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving));
  }

  @override
  int get hashCode => Object.hash(runtimeType, todaysMood, isSaving);

  /// Create a copy of HomeMoodUiState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeMoodUiStateImplCopyWith<_$HomeMoodUiStateImpl> get copyWith =>
      __$$HomeMoodUiStateImplCopyWithImpl<_$HomeMoodUiStateImpl>(
        this,
        _$identity,
      );
}

abstract class _HomeMoodUiState implements HomeMoodUiState {
  const factory _HomeMoodUiState({final int? todaysMood, final bool isSaving}) =
      _$HomeMoodUiStateImpl;

  @override
  int? get todaysMood;
  @override
  bool get isSaving;

  /// Create a copy of HomeMoodUiState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeMoodUiStateImplCopyWith<_$HomeMoodUiStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
