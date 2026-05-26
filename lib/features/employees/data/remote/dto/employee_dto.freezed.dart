// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employee_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EmployeeDto _$EmployeeDtoFromJson(Map<String, dynamic> json) {
  return _EmployeeDto.fromJson(json);
}

/// @nodoc
mixin _$EmployeeDto {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get branch => throw _privateConstructorUsedError;
  String get avatarUrl => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get joinedDate => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  bool get isHrbp => throw _privateConstructorUsedError;
  String get department => throw _privateConstructorUsedError;
  int? get reportsToId => throw _privateConstructorUsedError;

  /// Serializes this EmployeeDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EmployeeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EmployeeDtoCopyWith<EmployeeDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EmployeeDtoCopyWith<$Res> {
  factory $EmployeeDtoCopyWith(
    EmployeeDto value,
    $Res Function(EmployeeDto) then,
  ) = _$EmployeeDtoCopyWithImpl<$Res, EmployeeDto>;
  @useResult
  $Res call({
    int id,
    String name,
    String role,
    String branch,
    String avatarUrl,
    String email,
    String phone,
    String joinedDate,
    String bio,
    bool isHrbp,
    String department,
    int? reportsToId,
  });
}

/// @nodoc
class _$EmployeeDtoCopyWithImpl<$Res, $Val extends EmployeeDto>
    implements $EmployeeDtoCopyWith<$Res> {
  _$EmployeeDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EmployeeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? branch = null,
    Object? avatarUrl = null,
    Object? email = null,
    Object? phone = null,
    Object? joinedDate = null,
    Object? bio = null,
    Object? isHrbp = null,
    Object? department = null,
    Object? reportsToId = freezed,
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
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            branch: null == branch
                ? _value.branch
                : branch // ignore: cast_nullable_to_non_nullable
                      as String,
            avatarUrl: null == avatarUrl
                ? _value.avatarUrl
                : avatarUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            phone: null == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String,
            joinedDate: null == joinedDate
                ? _value.joinedDate
                : joinedDate // ignore: cast_nullable_to_non_nullable
                      as String,
            bio: null == bio
                ? _value.bio
                : bio // ignore: cast_nullable_to_non_nullable
                      as String,
            isHrbp: null == isHrbp
                ? _value.isHrbp
                : isHrbp // ignore: cast_nullable_to_non_nullable
                      as bool,
            department: null == department
                ? _value.department
                : department // ignore: cast_nullable_to_non_nullable
                      as String,
            reportsToId: freezed == reportsToId
                ? _value.reportsToId
                : reportsToId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EmployeeDtoImplCopyWith<$Res>
    implements $EmployeeDtoCopyWith<$Res> {
  factory _$$EmployeeDtoImplCopyWith(
    _$EmployeeDtoImpl value,
    $Res Function(_$EmployeeDtoImpl) then,
  ) = __$$EmployeeDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    String role,
    String branch,
    String avatarUrl,
    String email,
    String phone,
    String joinedDate,
    String bio,
    bool isHrbp,
    String department,
    int? reportsToId,
  });
}

/// @nodoc
class __$$EmployeeDtoImplCopyWithImpl<$Res>
    extends _$EmployeeDtoCopyWithImpl<$Res, _$EmployeeDtoImpl>
    implements _$$EmployeeDtoImplCopyWith<$Res> {
  __$$EmployeeDtoImplCopyWithImpl(
    _$EmployeeDtoImpl _value,
    $Res Function(_$EmployeeDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EmployeeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? role = null,
    Object? branch = null,
    Object? avatarUrl = null,
    Object? email = null,
    Object? phone = null,
    Object? joinedDate = null,
    Object? bio = null,
    Object? isHrbp = null,
    Object? department = null,
    Object? reportsToId = freezed,
  }) {
    return _then(
      _$EmployeeDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        branch: null == branch
            ? _value.branch
            : branch // ignore: cast_nullable_to_non_nullable
                  as String,
        avatarUrl: null == avatarUrl
            ? _value.avatarUrl
            : avatarUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        phone: null == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String,
        joinedDate: null == joinedDate
            ? _value.joinedDate
            : joinedDate // ignore: cast_nullable_to_non_nullable
                  as String,
        bio: null == bio
            ? _value.bio
            : bio // ignore: cast_nullable_to_non_nullable
                  as String,
        isHrbp: null == isHrbp
            ? _value.isHrbp
            : isHrbp // ignore: cast_nullable_to_non_nullable
                  as bool,
        department: null == department
            ? _value.department
            : department // ignore: cast_nullable_to_non_nullable
                  as String,
        reportsToId: freezed == reportsToId
            ? _value.reportsToId
            : reportsToId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EmployeeDtoImpl implements _EmployeeDto {
  const _$EmployeeDtoImpl({
    required this.id,
    required this.name,
    required this.role,
    required this.branch,
    required this.avatarUrl,
    required this.email,
    required this.phone,
    required this.joinedDate,
    required this.bio,
    this.isHrbp = false,
    required this.department,
    this.reportsToId,
  });

  factory _$EmployeeDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$EmployeeDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String role;
  @override
  final String branch;
  @override
  final String avatarUrl;
  @override
  final String email;
  @override
  final String phone;
  @override
  final String joinedDate;
  @override
  final String bio;
  @override
  @JsonKey()
  final bool isHrbp;
  @override
  final String department;
  @override
  final int? reportsToId;

  @override
  String toString() {
    return 'EmployeeDto(id: $id, name: $name, role: $role, branch: $branch, avatarUrl: $avatarUrl, email: $email, phone: $phone, joinedDate: $joinedDate, bio: $bio, isHrbp: $isHrbp, department: $department, reportsToId: $reportsToId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmployeeDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.joinedDate, joinedDate) ||
                other.joinedDate == joinedDate) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.isHrbp, isHrbp) || other.isHrbp == isHrbp) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.reportsToId, reportsToId) ||
                other.reportsToId == reportsToId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    role,
    branch,
    avatarUrl,
    email,
    phone,
    joinedDate,
    bio,
    isHrbp,
    department,
    reportsToId,
  );

  /// Create a copy of EmployeeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EmployeeDtoImplCopyWith<_$EmployeeDtoImpl> get copyWith =>
      __$$EmployeeDtoImplCopyWithImpl<_$EmployeeDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EmployeeDtoImplToJson(this);
  }
}

abstract class _EmployeeDto implements EmployeeDto {
  const factory _EmployeeDto({
    required final int id,
    required final String name,
    required final String role,
    required final String branch,
    required final String avatarUrl,
    required final String email,
    required final String phone,
    required final String joinedDate,
    required final String bio,
    final bool isHrbp,
    required final String department,
    final int? reportsToId,
  }) = _$EmployeeDtoImpl;

  factory _EmployeeDto.fromJson(Map<String, dynamic> json) =
      _$EmployeeDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get role;
  @override
  String get branch;
  @override
  String get avatarUrl;
  @override
  String get email;
  @override
  String get phone;
  @override
  String get joinedDate;
  @override
  String get bio;
  @override
  bool get isHrbp;
  @override
  String get department;
  @override
  int? get reportsToId;

  /// Create a copy of EmployeeDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EmployeeDtoImplCopyWith<_$EmployeeDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
