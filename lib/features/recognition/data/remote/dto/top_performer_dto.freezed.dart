// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'top_performer_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TopPerformerDto _$TopPerformerDtoFromJson(Map<String, dynamic> json) {
  return _TopPerformerDto.fromJson(json);
}

/// @nodoc
mixin _$TopPerformerDto {
  int get id => throw _privateConstructorUsedError;
  String get employeeName => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get branch => throw _privateConstructorUsedError;
  String get photoUrl => throw _privateConstructorUsedError;
  int get monthlyPoints => throw _privateConstructorUsedError;
  String get achievement => throw _privateConstructorUsedError;

  /// Serializes this TopPerformerDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TopPerformerDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TopPerformerDtoCopyWith<TopPerformerDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TopPerformerDtoCopyWith<$Res> {
  factory $TopPerformerDtoCopyWith(
    TopPerformerDto value,
    $Res Function(TopPerformerDto) then,
  ) = _$TopPerformerDtoCopyWithImpl<$Res, TopPerformerDto>;
  @useResult
  $Res call({
    int id,
    String employeeName,
    String role,
    String branch,
    String photoUrl,
    int monthlyPoints,
    String achievement,
  });
}

/// @nodoc
class _$TopPerformerDtoCopyWithImpl<$Res, $Val extends TopPerformerDto>
    implements $TopPerformerDtoCopyWith<$Res> {
  _$TopPerformerDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TopPerformerDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeName = null,
    Object? role = null,
    Object? branch = null,
    Object? photoUrl = null,
    Object? monthlyPoints = null,
    Object? achievement = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            employeeName: null == employeeName
                ? _value.employeeName
                : employeeName // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            branch: null == branch
                ? _value.branch
                : branch // ignore: cast_nullable_to_non_nullable
                      as String,
            photoUrl: null == photoUrl
                ? _value.photoUrl
                : photoUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            monthlyPoints: null == monthlyPoints
                ? _value.monthlyPoints
                : monthlyPoints // ignore: cast_nullable_to_non_nullable
                      as int,
            achievement: null == achievement
                ? _value.achievement
                : achievement // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TopPerformerDtoImplCopyWith<$Res>
    implements $TopPerformerDtoCopyWith<$Res> {
  factory _$$TopPerformerDtoImplCopyWith(
    _$TopPerformerDtoImpl value,
    $Res Function(_$TopPerformerDtoImpl) then,
  ) = __$$TopPerformerDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String employeeName,
    String role,
    String branch,
    String photoUrl,
    int monthlyPoints,
    String achievement,
  });
}

/// @nodoc
class __$$TopPerformerDtoImplCopyWithImpl<$Res>
    extends _$TopPerformerDtoCopyWithImpl<$Res, _$TopPerformerDtoImpl>
    implements _$$TopPerformerDtoImplCopyWith<$Res> {
  __$$TopPerformerDtoImplCopyWithImpl(
    _$TopPerformerDtoImpl _value,
    $Res Function(_$TopPerformerDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TopPerformerDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? employeeName = null,
    Object? role = null,
    Object? branch = null,
    Object? photoUrl = null,
    Object? monthlyPoints = null,
    Object? achievement = null,
  }) {
    return _then(
      _$TopPerformerDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        employeeName: null == employeeName
            ? _value.employeeName
            : employeeName // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        branch: null == branch
            ? _value.branch
            : branch // ignore: cast_nullable_to_non_nullable
                  as String,
        photoUrl: null == photoUrl
            ? _value.photoUrl
            : photoUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        monthlyPoints: null == monthlyPoints
            ? _value.monthlyPoints
            : monthlyPoints // ignore: cast_nullable_to_non_nullable
                  as int,
        achievement: null == achievement
            ? _value.achievement
            : achievement // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TopPerformerDtoImpl implements _TopPerformerDto {
  const _$TopPerformerDtoImpl({
    required this.id,
    required this.employeeName,
    required this.role,
    required this.branch,
    required this.photoUrl,
    required this.monthlyPoints,
    required this.achievement,
  });

  factory _$TopPerformerDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TopPerformerDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String employeeName;
  @override
  final String role;
  @override
  final String branch;
  @override
  final String photoUrl;
  @override
  final int monthlyPoints;
  @override
  final String achievement;

  @override
  String toString() {
    return 'TopPerformerDto(id: $id, employeeName: $employeeName, role: $role, branch: $branch, photoUrl: $photoUrl, monthlyPoints: $monthlyPoints, achievement: $achievement)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TopPerformerDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.employeeName, employeeName) ||
                other.employeeName == employeeName) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.monthlyPoints, monthlyPoints) ||
                other.monthlyPoints == monthlyPoints) &&
            (identical(other.achievement, achievement) ||
                other.achievement == achievement));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    employeeName,
    role,
    branch,
    photoUrl,
    monthlyPoints,
    achievement,
  );

  /// Create a copy of TopPerformerDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TopPerformerDtoImplCopyWith<_$TopPerformerDtoImpl> get copyWith =>
      __$$TopPerformerDtoImplCopyWithImpl<_$TopPerformerDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TopPerformerDtoImplToJson(this);
  }
}

abstract class _TopPerformerDto implements TopPerformerDto {
  const factory _TopPerformerDto({
    required final int id,
    required final String employeeName,
    required final String role,
    required final String branch,
    required final String photoUrl,
    required final int monthlyPoints,
    required final String achievement,
  }) = _$TopPerformerDtoImpl;

  factory _TopPerformerDto.fromJson(Map<String, dynamic> json) =
      _$TopPerformerDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get employeeName;
  @override
  String get role;
  @override
  String get branch;
  @override
  String get photoUrl;
  @override
  int get monthlyPoints;
  @override
  String get achievement;

  /// Create a copy of TopPerformerDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TopPerformerDtoImplCopyWith<_$TopPerformerDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
