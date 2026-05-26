// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'policy_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PolicyDto _$PolicyDtoFromJson(Map<String, dynamic> json) {
  return _PolicyDto.fromJson(json);
}

/// @nodoc
mixin _$PolicyDto {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get body => throw _privateConstructorUsedError;
  String get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this PolicyDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PolicyDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PolicyDtoCopyWith<PolicyDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PolicyDtoCopyWith<$Res> {
  factory $PolicyDtoCopyWith(PolicyDto value, $Res Function(PolicyDto) then) =
      _$PolicyDtoCopyWithImpl<$Res, PolicyDto>;
  @useResult
  $Res call({
    int id,
    String title,
    String category,
    String body,
    String lastUpdated,
  });
}

/// @nodoc
class _$PolicyDtoCopyWithImpl<$Res, $Val extends PolicyDto>
    implements $PolicyDtoCopyWith<$Res> {
  _$PolicyDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PolicyDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? body = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            body: null == body
                ? _value.body
                : body // ignore: cast_nullable_to_non_nullable
                      as String,
            lastUpdated: null == lastUpdated
                ? _value.lastUpdated
                : lastUpdated // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PolicyDtoImplCopyWith<$Res>
    implements $PolicyDtoCopyWith<$Res> {
  factory _$$PolicyDtoImplCopyWith(
    _$PolicyDtoImpl value,
    $Res Function(_$PolicyDtoImpl) then,
  ) = __$$PolicyDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String category,
    String body,
    String lastUpdated,
  });
}

/// @nodoc
class __$$PolicyDtoImplCopyWithImpl<$Res>
    extends _$PolicyDtoCopyWithImpl<$Res, _$PolicyDtoImpl>
    implements _$$PolicyDtoImplCopyWith<$Res> {
  __$$PolicyDtoImplCopyWithImpl(
    _$PolicyDtoImpl _value,
    $Res Function(_$PolicyDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PolicyDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? category = null,
    Object? body = null,
    Object? lastUpdated = null,
  }) {
    return _then(
      _$PolicyDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        body: null == body
            ? _value.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
        lastUpdated: null == lastUpdated
            ? _value.lastUpdated
            : lastUpdated // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PolicyDtoImpl implements _PolicyDto {
  const _$PolicyDtoImpl({
    required this.id,
    required this.title,
    required this.category,
    required this.body,
    required this.lastUpdated,
  });

  factory _$PolicyDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PolicyDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String category;
  @override
  final String body;
  @override
  final String lastUpdated;

  @override
  String toString() {
    return 'PolicyDto(id: $id, title: $title, category: $category, body: $body, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PolicyDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, category, body, lastUpdated);

  /// Create a copy of PolicyDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PolicyDtoImplCopyWith<_$PolicyDtoImpl> get copyWith =>
      __$$PolicyDtoImplCopyWithImpl<_$PolicyDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PolicyDtoImplToJson(this);
  }
}

abstract class _PolicyDto implements PolicyDto {
  const factory _PolicyDto({
    required final int id,
    required final String title,
    required final String category,
    required final String body,
    required final String lastUpdated,
  }) = _$PolicyDtoImpl;

  factory _PolicyDto.fromJson(Map<String, dynamic> json) =
      _$PolicyDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String get category;
  @override
  String get body;
  @override
  String get lastUpdated;

  /// Create a copy of PolicyDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PolicyDtoImplCopyWith<_$PolicyDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
