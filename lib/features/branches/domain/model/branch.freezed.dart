// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branch.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Branch {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get region => throw _privateConstructorUsedError;
  String get manager => throw _privateConstructorUsedError;
  int get employeeCount => throw _privateConstructorUsedError;
  int get performanceScore => throw _privateConstructorUsedError;
  String get trendDirection => throw _privateConstructorUsedError;
  String get heroImageUrl => throw _privateConstructorUsedError;

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BranchCopyWith<Branch> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BranchCopyWith<$Res> {
  factory $BranchCopyWith(Branch value, $Res Function(Branch) then) =
      _$BranchCopyWithImpl<$Res, Branch>;
  @useResult
  $Res call({
    int id,
    String name,
    String region,
    String manager,
    int employeeCount,
    int performanceScore,
    String trendDirection,
    String heroImageUrl,
  });
}

/// @nodoc
class _$BranchCopyWithImpl<$Res, $Val extends Branch>
    implements $BranchCopyWith<$Res> {
  _$BranchCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? region = null,
    Object? manager = null,
    Object? employeeCount = null,
    Object? performanceScore = null,
    Object? trendDirection = null,
    Object? heroImageUrl = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            region: null == region
                ? _value.region
                : region // ignore: cast_nullable_to_non_nullable
                      as String,
            manager: null == manager
                ? _value.manager
                : manager // ignore: cast_nullable_to_non_nullable
                      as String,
            employeeCount: null == employeeCount
                ? _value.employeeCount
                : employeeCount // ignore: cast_nullable_to_non_nullable
                      as int,
            performanceScore: null == performanceScore
                ? _value.performanceScore
                : performanceScore // ignore: cast_nullable_to_non_nullable
                      as int,
            trendDirection: null == trendDirection
                ? _value.trendDirection
                : trendDirection // ignore: cast_nullable_to_non_nullable
                      as String,
            heroImageUrl: null == heroImageUrl
                ? _value.heroImageUrl
                : heroImageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BranchImplCopyWith<$Res> implements $BranchCopyWith<$Res> {
  factory _$$BranchImplCopyWith(
    _$BranchImpl value,
    $Res Function(_$BranchImpl) then,
  ) = __$$BranchImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    String region,
    String manager,
    int employeeCount,
    int performanceScore,
    String trendDirection,
    String heroImageUrl,
  });
}

/// @nodoc
class __$$BranchImplCopyWithImpl<$Res>
    extends _$BranchCopyWithImpl<$Res, _$BranchImpl>
    implements _$$BranchImplCopyWith<$Res> {
  __$$BranchImplCopyWithImpl(
    _$BranchImpl _value,
    $Res Function(_$BranchImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? region = null,
    Object? manager = null,
    Object? employeeCount = null,
    Object? performanceScore = null,
    Object? trendDirection = null,
    Object? heroImageUrl = null,
  }) {
    return _then(
      _$BranchImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        region: null == region
            ? _value.region
            : region // ignore: cast_nullable_to_non_nullable
                  as String,
        manager: null == manager
            ? _value.manager
            : manager // ignore: cast_nullable_to_non_nullable
                  as String,
        employeeCount: null == employeeCount
            ? _value.employeeCount
            : employeeCount // ignore: cast_nullable_to_non_nullable
                  as int,
        performanceScore: null == performanceScore
            ? _value.performanceScore
            : performanceScore // ignore: cast_nullable_to_non_nullable
                  as int,
        trendDirection: null == trendDirection
            ? _value.trendDirection
            : trendDirection // ignore: cast_nullable_to_non_nullable
                  as String,
        heroImageUrl: null == heroImageUrl
            ? _value.heroImageUrl
            : heroImageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$BranchImpl implements _Branch {
  const _$BranchImpl({
    required this.id,
    required this.name,
    required this.region,
    required this.manager,
    required this.employeeCount,
    required this.performanceScore,
    required this.trendDirection,
    required this.heroImageUrl,
  });

  @override
  final int id;
  @override
  final String name;
  @override
  final String region;
  @override
  final String manager;
  @override
  final int employeeCount;
  @override
  final int performanceScore;
  @override
  final String trendDirection;
  @override
  final String heroImageUrl;

  @override
  String toString() {
    return 'Branch(id: $id, name: $name, region: $region, manager: $manager, employeeCount: $employeeCount, performanceScore: $performanceScore, trendDirection: $trendDirection, heroImageUrl: $heroImageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BranchImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.manager, manager) || other.manager == manager) &&
            (identical(other.employeeCount, employeeCount) ||
                other.employeeCount == employeeCount) &&
            (identical(other.performanceScore, performanceScore) ||
                other.performanceScore == performanceScore) &&
            (identical(other.trendDirection, trendDirection) ||
                other.trendDirection == trendDirection) &&
            (identical(other.heroImageUrl, heroImageUrl) ||
                other.heroImageUrl == heroImageUrl));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    region,
    manager,
    employeeCount,
    performanceScore,
    trendDirection,
    heroImageUrl,
  );

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BranchImplCopyWith<_$BranchImpl> get copyWith =>
      __$$BranchImplCopyWithImpl<_$BranchImpl>(this, _$identity);
}

abstract class _Branch implements Branch {
  const factory _Branch({
    required final int id,
    required final String name,
    required final String region,
    required final String manager,
    required final int employeeCount,
    required final int performanceScore,
    required final String trendDirection,
    required final String heroImageUrl,
  }) = _$BranchImpl;

  @override
  int get id;
  @override
  String get name;
  @override
  String get region;
  @override
  String get manager;
  @override
  int get employeeCount;
  @override
  int get performanceScore;
  @override
  String get trendDirection;
  @override
  String get heroImageUrl;

  /// Create a copy of Branch
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BranchImplCopyWith<_$BranchImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
