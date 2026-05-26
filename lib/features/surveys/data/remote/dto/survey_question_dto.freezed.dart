// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'survey_question_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SurveyQuestionDto _$SurveyQuestionDtoFromJson(Map<String, dynamic> json) {
  return _SurveyQuestionDto.fromJson(json);
}

/// @nodoc
mixin _$SurveyQuestionDto {
  int get id => throw _privateConstructorUsedError;
  String get prompt => throw _privateConstructorUsedError;
  String get questionType => throw _privateConstructorUsedError;
  List<String> get options => throw _privateConstructorUsedError;
  bool get isRequired => throw _privateConstructorUsedError;

  /// Serializes this SurveyQuestionDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SurveyQuestionDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SurveyQuestionDtoCopyWith<SurveyQuestionDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SurveyQuestionDtoCopyWith<$Res> {
  factory $SurveyQuestionDtoCopyWith(
    SurveyQuestionDto value,
    $Res Function(SurveyQuestionDto) then,
  ) = _$SurveyQuestionDtoCopyWithImpl<$Res, SurveyQuestionDto>;
  @useResult
  $Res call({
    int id,
    String prompt,
    String questionType,
    List<String> options,
    bool isRequired,
  });
}

/// @nodoc
class _$SurveyQuestionDtoCopyWithImpl<$Res, $Val extends SurveyQuestionDto>
    implements $SurveyQuestionDtoCopyWith<$Res> {
  _$SurveyQuestionDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SurveyQuestionDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? prompt = null,
    Object? questionType = null,
    Object? options = null,
    Object? isRequired = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            prompt: null == prompt
                ? _value.prompt
                : prompt // ignore: cast_nullable_to_non_nullable
                      as String,
            questionType: null == questionType
                ? _value.questionType
                : questionType // ignore: cast_nullable_to_non_nullable
                      as String,
            options: null == options
                ? _value.options
                : options // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            isRequired: null == isRequired
                ? _value.isRequired
                : isRequired // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SurveyQuestionDtoImplCopyWith<$Res>
    implements $SurveyQuestionDtoCopyWith<$Res> {
  factory _$$SurveyQuestionDtoImplCopyWith(
    _$SurveyQuestionDtoImpl value,
    $Res Function(_$SurveyQuestionDtoImpl) then,
  ) = __$$SurveyQuestionDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String prompt,
    String questionType,
    List<String> options,
    bool isRequired,
  });
}

/// @nodoc
class __$$SurveyQuestionDtoImplCopyWithImpl<$Res>
    extends _$SurveyQuestionDtoCopyWithImpl<$Res, _$SurveyQuestionDtoImpl>
    implements _$$SurveyQuestionDtoImplCopyWith<$Res> {
  __$$SurveyQuestionDtoImplCopyWithImpl(
    _$SurveyQuestionDtoImpl _value,
    $Res Function(_$SurveyQuestionDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SurveyQuestionDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? prompt = null,
    Object? questionType = null,
    Object? options = null,
    Object? isRequired = null,
  }) {
    return _then(
      _$SurveyQuestionDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        prompt: null == prompt
            ? _value.prompt
            : prompt // ignore: cast_nullable_to_non_nullable
                  as String,
        questionType: null == questionType
            ? _value.questionType
            : questionType // ignore: cast_nullable_to_non_nullable
                  as String,
        options: null == options
            ? _value._options
            : options // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        isRequired: null == isRequired
            ? _value.isRequired
            : isRequired // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SurveyQuestionDtoImpl implements _SurveyQuestionDto {
  const _$SurveyQuestionDtoImpl({
    required this.id,
    required this.prompt,
    required this.questionType,
    final List<String> options = const <String>[],
    this.isRequired = true,
  }) : _options = options;

  factory _$SurveyQuestionDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SurveyQuestionDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String prompt;
  @override
  final String questionType;
  final List<String> _options;
  @override
  @JsonKey()
  List<String> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  @JsonKey()
  final bool isRequired;

  @override
  String toString() {
    return 'SurveyQuestionDto(id: $id, prompt: $prompt, questionType: $questionType, options: $options, isRequired: $isRequired)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SurveyQuestionDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.prompt, prompt) || other.prompt == prompt) &&
            (identical(other.questionType, questionType) ||
                other.questionType == questionType) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.isRequired, isRequired) ||
                other.isRequired == isRequired));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    prompt,
    questionType,
    const DeepCollectionEquality().hash(_options),
    isRequired,
  );

  /// Create a copy of SurveyQuestionDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SurveyQuestionDtoImplCopyWith<_$SurveyQuestionDtoImpl> get copyWith =>
      __$$SurveyQuestionDtoImplCopyWithImpl<_$SurveyQuestionDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SurveyQuestionDtoImplToJson(this);
  }
}

abstract class _SurveyQuestionDto implements SurveyQuestionDto {
  const factory _SurveyQuestionDto({
    required final int id,
    required final String prompt,
    required final String questionType,
    final List<String> options,
    final bool isRequired,
  }) = _$SurveyQuestionDtoImpl;

  factory _SurveyQuestionDto.fromJson(Map<String, dynamic> json) =
      _$SurveyQuestionDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get prompt;
  @override
  String get questionType;
  @override
  List<String> get options;
  @override
  bool get isRequired;

  /// Create a copy of SurveyQuestionDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SurveyQuestionDtoImplCopyWith<_$SurveyQuestionDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
