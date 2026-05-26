// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'survey_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SurveyDto _$SurveyDtoFromJson(Map<String, dynamic> json) {
  return _SurveyDto.fromJson(json);
}

/// @nodoc
mixin _$SurveyDto {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  List<SurveyQuestionDto> get questions => throw _privateConstructorUsedError;
  int get estimatedMinutes => throw _privateConstructorUsedError;
  String get deadline => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;

  /// Serializes this SurveyDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SurveyDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SurveyDtoCopyWith<SurveyDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SurveyDtoCopyWith<$Res> {
  factory $SurveyDtoCopyWith(SurveyDto value, $Res Function(SurveyDto) then) =
      _$SurveyDtoCopyWithImpl<$Res, SurveyDto>;
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    List<SurveyQuestionDto> questions,
    int estimatedMinutes,
    String deadline,
    bool isCompleted,
  });
}

/// @nodoc
class _$SurveyDtoCopyWithImpl<$Res, $Val extends SurveyDto>
    implements $SurveyDtoCopyWith<$Res> {
  _$SurveyDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SurveyDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? questions = null,
    Object? estimatedMinutes = null,
    Object? deadline = null,
    Object? isCompleted = null,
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
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            questions: null == questions
                ? _value.questions
                : questions // ignore: cast_nullable_to_non_nullable
                      as List<SurveyQuestionDto>,
            estimatedMinutes: null == estimatedMinutes
                ? _value.estimatedMinutes
                : estimatedMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            deadline: null == deadline
                ? _value.deadline
                : deadline // ignore: cast_nullable_to_non_nullable
                      as String,
            isCompleted: null == isCompleted
                ? _value.isCompleted
                : isCompleted // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SurveyDtoImplCopyWith<$Res>
    implements $SurveyDtoCopyWith<$Res> {
  factory _$$SurveyDtoImplCopyWith(
    _$SurveyDtoImpl value,
    $Res Function(_$SurveyDtoImpl) then,
  ) = __$$SurveyDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    List<SurveyQuestionDto> questions,
    int estimatedMinutes,
    String deadline,
    bool isCompleted,
  });
}

/// @nodoc
class __$$SurveyDtoImplCopyWithImpl<$Res>
    extends _$SurveyDtoCopyWithImpl<$Res, _$SurveyDtoImpl>
    implements _$$SurveyDtoImplCopyWith<$Res> {
  __$$SurveyDtoImplCopyWithImpl(
    _$SurveyDtoImpl _value,
    $Res Function(_$SurveyDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SurveyDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? questions = null,
    Object? estimatedMinutes = null,
    Object? deadline = null,
    Object? isCompleted = null,
  }) {
    return _then(
      _$SurveyDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        questions: null == questions
            ? _value._questions
            : questions // ignore: cast_nullable_to_non_nullable
                  as List<SurveyQuestionDto>,
        estimatedMinutes: null == estimatedMinutes
            ? _value.estimatedMinutes
            : estimatedMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        deadline: null == deadline
            ? _value.deadline
            : deadline // ignore: cast_nullable_to_non_nullable
                  as String,
        isCompleted: null == isCompleted
            ? _value.isCompleted
            : isCompleted // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SurveyDtoImpl implements _SurveyDto {
  const _$SurveyDtoImpl({
    required this.id,
    required this.title,
    required this.description,
    required final List<SurveyQuestionDto> questions,
    required this.estimatedMinutes,
    required this.deadline,
    this.isCompleted = false,
  }) : _questions = questions;

  factory _$SurveyDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SurveyDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String description;
  final List<SurveyQuestionDto> _questions;
  @override
  List<SurveyQuestionDto> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  final int estimatedMinutes;
  @override
  final String deadline;
  @override
  @JsonKey()
  final bool isCompleted;

  @override
  String toString() {
    return 'SurveyDto(id: $id, title: $title, description: $description, questions: $questions, estimatedMinutes: $estimatedMinutes, deadline: $deadline, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SurveyDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(
              other._questions,
              _questions,
            ) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes) &&
            (identical(other.deadline, deadline) ||
                other.deadline == deadline) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    const DeepCollectionEquality().hash(_questions),
    estimatedMinutes,
    deadline,
    isCompleted,
  );

  /// Create a copy of SurveyDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SurveyDtoImplCopyWith<_$SurveyDtoImpl> get copyWith =>
      __$$SurveyDtoImplCopyWithImpl<_$SurveyDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SurveyDtoImplToJson(this);
  }
}

abstract class _SurveyDto implements SurveyDto {
  const factory _SurveyDto({
    required final int id,
    required final String title,
    required final String description,
    required final List<SurveyQuestionDto> questions,
    required final int estimatedMinutes,
    required final String deadline,
    final bool isCompleted,
  }) = _$SurveyDtoImpl;

  factory _SurveyDto.fromJson(Map<String, dynamic> json) =
      _$SurveyDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String get description;
  @override
  List<SurveyQuestionDto> get questions;
  @override
  int get estimatedMinutes;
  @override
  String get deadline;
  @override
  bool get isCompleted;

  /// Create a copy of SurveyDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SurveyDtoImplCopyWith<_$SurveyDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
