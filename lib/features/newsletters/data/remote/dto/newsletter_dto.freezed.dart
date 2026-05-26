// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'newsletter_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

NewsletterDto _$NewsletterDtoFromJson(Map<String, dynamic> json) {
  return _NewsletterDto.fromJson(json);
}

/// @nodoc
mixin _$NewsletterDto {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get excerpt => throw _privateConstructorUsedError;
  String get body => throw _privateConstructorUsedError;
  String get heroImageUrl => throw _privateConstructorUsedError;
  String get authorName => throw _privateConstructorUsedError;
  String get authorAvatarUrl => throw _privateConstructorUsedError;
  String get publishedAt => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  int get readTimeMinutes => throw _privateConstructorUsedError;
  int get likes => throw _privateConstructorUsedError;

  /// Serializes this NewsletterDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NewsletterDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NewsletterDtoCopyWith<NewsletterDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsletterDtoCopyWith<$Res> {
  factory $NewsletterDtoCopyWith(
    NewsletterDto value,
    $Res Function(NewsletterDto) then,
  ) = _$NewsletterDtoCopyWithImpl<$Res, NewsletterDto>;
  @useResult
  $Res call({
    int id,
    String title,
    String excerpt,
    String body,
    String heroImageUrl,
    String authorName,
    String authorAvatarUrl,
    String publishedAt,
    String category,
    int readTimeMinutes,
    int likes,
  });
}

/// @nodoc
class _$NewsletterDtoCopyWithImpl<$Res, $Val extends NewsletterDto>
    implements $NewsletterDtoCopyWith<$Res> {
  _$NewsletterDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NewsletterDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? excerpt = null,
    Object? body = null,
    Object? heroImageUrl = null,
    Object? authorName = null,
    Object? authorAvatarUrl = null,
    Object? publishedAt = null,
    Object? category = null,
    Object? readTimeMinutes = null,
    Object? likes = null,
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
            excerpt: null == excerpt
                ? _value.excerpt
                : excerpt // ignore: cast_nullable_to_non_nullable
                      as String,
            body: null == body
                ? _value.body
                : body // ignore: cast_nullable_to_non_nullable
                      as String,
            heroImageUrl: null == heroImageUrl
                ? _value.heroImageUrl
                : heroImageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            authorName: null == authorName
                ? _value.authorName
                : authorName // ignore: cast_nullable_to_non_nullable
                      as String,
            authorAvatarUrl: null == authorAvatarUrl
                ? _value.authorAvatarUrl
                : authorAvatarUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            publishedAt: null == publishedAt
                ? _value.publishedAt
                : publishedAt // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            readTimeMinutes: null == readTimeMinutes
                ? _value.readTimeMinutes
                : readTimeMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            likes: null == likes
                ? _value.likes
                : likes // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$NewsletterDtoImplCopyWith<$Res>
    implements $NewsletterDtoCopyWith<$Res> {
  factory _$$NewsletterDtoImplCopyWith(
    _$NewsletterDtoImpl value,
    $Res Function(_$NewsletterDtoImpl) then,
  ) = __$$NewsletterDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String excerpt,
    String body,
    String heroImageUrl,
    String authorName,
    String authorAvatarUrl,
    String publishedAt,
    String category,
    int readTimeMinutes,
    int likes,
  });
}

/// @nodoc
class __$$NewsletterDtoImplCopyWithImpl<$Res>
    extends _$NewsletterDtoCopyWithImpl<$Res, _$NewsletterDtoImpl>
    implements _$$NewsletterDtoImplCopyWith<$Res> {
  __$$NewsletterDtoImplCopyWithImpl(
    _$NewsletterDtoImpl _value,
    $Res Function(_$NewsletterDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of NewsletterDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? excerpt = null,
    Object? body = null,
    Object? heroImageUrl = null,
    Object? authorName = null,
    Object? authorAvatarUrl = null,
    Object? publishedAt = null,
    Object? category = null,
    Object? readTimeMinutes = null,
    Object? likes = null,
  }) {
    return _then(
      _$NewsletterDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        excerpt: null == excerpt
            ? _value.excerpt
            : excerpt // ignore: cast_nullable_to_non_nullable
                  as String,
        body: null == body
            ? _value.body
            : body // ignore: cast_nullable_to_non_nullable
                  as String,
        heroImageUrl: null == heroImageUrl
            ? _value.heroImageUrl
            : heroImageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        authorName: null == authorName
            ? _value.authorName
            : authorName // ignore: cast_nullable_to_non_nullable
                  as String,
        authorAvatarUrl: null == authorAvatarUrl
            ? _value.authorAvatarUrl
            : authorAvatarUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        publishedAt: null == publishedAt
            ? _value.publishedAt
            : publishedAt // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        readTimeMinutes: null == readTimeMinutes
            ? _value.readTimeMinutes
            : readTimeMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        likes: null == likes
            ? _value.likes
            : likes // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$NewsletterDtoImpl implements _NewsletterDto {
  const _$NewsletterDtoImpl({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.body,
    required this.heroImageUrl,
    required this.authorName,
    required this.authorAvatarUrl,
    required this.publishedAt,
    required this.category,
    required this.readTimeMinutes,
    required this.likes,
  });

  factory _$NewsletterDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewsletterDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String excerpt;
  @override
  final String body;
  @override
  final String heroImageUrl;
  @override
  final String authorName;
  @override
  final String authorAvatarUrl;
  @override
  final String publishedAt;
  @override
  final String category;
  @override
  final int readTimeMinutes;
  @override
  final int likes;

  @override
  String toString() {
    return 'NewsletterDto(id: $id, title: $title, excerpt: $excerpt, body: $body, heroImageUrl: $heroImageUrl, authorName: $authorName, authorAvatarUrl: $authorAvatarUrl, publishedAt: $publishedAt, category: $category, readTimeMinutes: $readTimeMinutes, likes: $likes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsletterDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.excerpt, excerpt) || other.excerpt == excerpt) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.heroImageUrl, heroImageUrl) ||
                other.heroImageUrl == heroImageUrl) &&
            (identical(other.authorName, authorName) ||
                other.authorName == authorName) &&
            (identical(other.authorAvatarUrl, authorAvatarUrl) ||
                other.authorAvatarUrl == authorAvatarUrl) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.readTimeMinutes, readTimeMinutes) ||
                other.readTimeMinutes == readTimeMinutes) &&
            (identical(other.likes, likes) || other.likes == likes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    excerpt,
    body,
    heroImageUrl,
    authorName,
    authorAvatarUrl,
    publishedAt,
    category,
    readTimeMinutes,
    likes,
  );

  /// Create a copy of NewsletterDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsletterDtoImplCopyWith<_$NewsletterDtoImpl> get copyWith =>
      __$$NewsletterDtoImplCopyWithImpl<_$NewsletterDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewsletterDtoImplToJson(this);
  }
}

abstract class _NewsletterDto implements NewsletterDto {
  const factory _NewsletterDto({
    required final int id,
    required final String title,
    required final String excerpt,
    required final String body,
    required final String heroImageUrl,
    required final String authorName,
    required final String authorAvatarUrl,
    required final String publishedAt,
    required final String category,
    required final int readTimeMinutes,
    required final int likes,
  }) = _$NewsletterDtoImpl;

  factory _NewsletterDto.fromJson(Map<String, dynamic> json) =
      _$NewsletterDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String get excerpt;
  @override
  String get body;
  @override
  String get heroImageUrl;
  @override
  String get authorName;
  @override
  String get authorAvatarUrl;
  @override
  String get publishedAt;
  @override
  String get category;
  @override
  int get readTimeMinutes;
  @override
  int get likes;

  /// Create a copy of NewsletterDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NewsletterDtoImplCopyWith<_$NewsletterDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
