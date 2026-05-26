// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'points_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PointsState {
  int get totalPoints => throw _privateConstructorUsedError;
  int get level => throw _privateConstructorUsedError;
  double get levelProgress => throw _privateConstructorUsedError;
  int get streakDays => throw _privateConstructorUsedError;
  int get badgesEarnedCount => throw _privateConstructorUsedError;

  /// Create a copy of PointsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PointsStateCopyWith<PointsState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PointsStateCopyWith<$Res> {
  factory $PointsStateCopyWith(
    PointsState value,
    $Res Function(PointsState) then,
  ) = _$PointsStateCopyWithImpl<$Res, PointsState>;
  @useResult
  $Res call({
    int totalPoints,
    int level,
    double levelProgress,
    int streakDays,
    int badgesEarnedCount,
  });
}

/// @nodoc
class _$PointsStateCopyWithImpl<$Res, $Val extends PointsState>
    implements $PointsStateCopyWith<$Res> {
  _$PointsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PointsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPoints = null,
    Object? level = null,
    Object? levelProgress = null,
    Object? streakDays = null,
    Object? badgesEarnedCount = null,
  }) {
    return _then(
      _value.copyWith(
            totalPoints: null == totalPoints
                ? _value.totalPoints
                : totalPoints // ignore: cast_nullable_to_non_nullable
                      as int,
            level: null == level
                ? _value.level
                : level // ignore: cast_nullable_to_non_nullable
                      as int,
            levelProgress: null == levelProgress
                ? _value.levelProgress
                : levelProgress // ignore: cast_nullable_to_non_nullable
                      as double,
            streakDays: null == streakDays
                ? _value.streakDays
                : streakDays // ignore: cast_nullable_to_non_nullable
                      as int,
            badgesEarnedCount: null == badgesEarnedCount
                ? _value.badgesEarnedCount
                : badgesEarnedCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PointsStateImplCopyWith<$Res>
    implements $PointsStateCopyWith<$Res> {
  factory _$$PointsStateImplCopyWith(
    _$PointsStateImpl value,
    $Res Function(_$PointsStateImpl) then,
  ) = __$$PointsStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalPoints,
    int level,
    double levelProgress,
    int streakDays,
    int badgesEarnedCount,
  });
}

/// @nodoc
class __$$PointsStateImplCopyWithImpl<$Res>
    extends _$PointsStateCopyWithImpl<$Res, _$PointsStateImpl>
    implements _$$PointsStateImplCopyWith<$Res> {
  __$$PointsStateImplCopyWithImpl(
    _$PointsStateImpl _value,
    $Res Function(_$PointsStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PointsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalPoints = null,
    Object? level = null,
    Object? levelProgress = null,
    Object? streakDays = null,
    Object? badgesEarnedCount = null,
  }) {
    return _then(
      _$PointsStateImpl(
        totalPoints: null == totalPoints
            ? _value.totalPoints
            : totalPoints // ignore: cast_nullable_to_non_nullable
                  as int,
        level: null == level
            ? _value.level
            : level // ignore: cast_nullable_to_non_nullable
                  as int,
        levelProgress: null == levelProgress
            ? _value.levelProgress
            : levelProgress // ignore: cast_nullable_to_non_nullable
                  as double,
        streakDays: null == streakDays
            ? _value.streakDays
            : streakDays // ignore: cast_nullable_to_non_nullable
                  as int,
        badgesEarnedCount: null == badgesEarnedCount
            ? _value.badgesEarnedCount
            : badgesEarnedCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$PointsStateImpl implements _PointsState {
  const _$PointsStateImpl({
    this.totalPoints = 0,
    this.level = 1,
    this.levelProgress = 0.0,
    this.streakDays = 0,
    this.badgesEarnedCount = 0,
  });

  @override
  @JsonKey()
  final int totalPoints;
  @override
  @JsonKey()
  final int level;
  @override
  @JsonKey()
  final double levelProgress;
  @override
  @JsonKey()
  final int streakDays;
  @override
  @JsonKey()
  final int badgesEarnedCount;

  @override
  String toString() {
    return 'PointsState(totalPoints: $totalPoints, level: $level, levelProgress: $levelProgress, streakDays: $streakDays, badgesEarnedCount: $badgesEarnedCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PointsStateImpl &&
            (identical(other.totalPoints, totalPoints) ||
                other.totalPoints == totalPoints) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.levelProgress, levelProgress) ||
                other.levelProgress == levelProgress) &&
            (identical(other.streakDays, streakDays) ||
                other.streakDays == streakDays) &&
            (identical(other.badgesEarnedCount, badgesEarnedCount) ||
                other.badgesEarnedCount == badgesEarnedCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalPoints,
    level,
    levelProgress,
    streakDays,
    badgesEarnedCount,
  );

  /// Create a copy of PointsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PointsStateImplCopyWith<_$PointsStateImpl> get copyWith =>
      __$$PointsStateImplCopyWithImpl<_$PointsStateImpl>(this, _$identity);
}

abstract class _PointsState implements PointsState {
  const factory _PointsState({
    final int totalPoints,
    final int level,
    final double levelProgress,
    final int streakDays,
    final int badgesEarnedCount,
  }) = _$PointsStateImpl;

  @override
  int get totalPoints;
  @override
  int get level;
  @override
  double get levelProgress;
  @override
  int get streakDays;
  @override
  int get badgesEarnedCount;

  /// Create a copy of PointsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PointsStateImplCopyWith<_$PointsStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
