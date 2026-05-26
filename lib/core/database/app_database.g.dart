// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $NewslettersTableTable extends NewslettersTable
    with TableInfo<$NewslettersTableTable, NewslettersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NewslettersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excerptMeta = const VerificationMeta(
    'excerpt',
  );
  @override
  late final GeneratedColumn<String> excerpt = GeneratedColumn<String>(
    'excerpt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _heroImageUrlMeta = const VerificationMeta(
    'heroImageUrl',
  );
  @override
  late final GeneratedColumn<String> heroImageUrl = GeneratedColumn<String>(
    'hero_image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _authorNameMeta = const VerificationMeta(
    'authorName',
  );
  @override
  late final GeneratedColumn<String> authorName = GeneratedColumn<String>(
    'author_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorAvatarUrlMeta = const VerificationMeta(
    'authorAvatarUrl',
  );
  @override
  late final GeneratedColumn<String> authorAvatarUrl = GeneratedColumn<String>(
    'author_avatar_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _publishedAtMeta = const VerificationMeta(
    'publishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> publishedAt = GeneratedColumn<DateTime>(
    'published_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readTimeMinutesMeta = const VerificationMeta(
    'readTimeMinutes',
  );
  @override
  late final GeneratedColumn<int> readTimeMinutes = GeneratedColumn<int>(
    'read_time_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _likesMeta = const VerificationMeta('likes');
  @override
  late final GeneratedColumn<int> likes = GeneratedColumn<int>(
    'likes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'newsletters_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<NewslettersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('excerpt')) {
      context.handle(
        _excerptMeta,
        excerpt.isAcceptableOrUnknown(data['excerpt']!, _excerptMeta),
      );
    } else if (isInserting) {
      context.missing(_excerptMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('hero_image_url')) {
      context.handle(
        _heroImageUrlMeta,
        heroImageUrl.isAcceptableOrUnknown(
          data['hero_image_url']!,
          _heroImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('author_name')) {
      context.handle(
        _authorNameMeta,
        authorName.isAcceptableOrUnknown(data['author_name']!, _authorNameMeta),
      );
    } else if (isInserting) {
      context.missing(_authorNameMeta);
    }
    if (data.containsKey('author_avatar_url')) {
      context.handle(
        _authorAvatarUrlMeta,
        authorAvatarUrl.isAcceptableOrUnknown(
          data['author_avatar_url']!,
          _authorAvatarUrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_authorAvatarUrlMeta);
    }
    if (data.containsKey('published_at')) {
      context.handle(
        _publishedAtMeta,
        publishedAt.isAcceptableOrUnknown(
          data['published_at']!,
          _publishedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publishedAtMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('read_time_minutes')) {
      context.handle(
        _readTimeMinutesMeta,
        readTimeMinutes.isAcceptableOrUnknown(
          data['read_time_minutes']!,
          _readTimeMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_readTimeMinutesMeta);
    }
    if (data.containsKey('likes')) {
      context.handle(
        _likesMeta,
        likes.isAcceptableOrUnknown(data['likes']!, _likesMeta),
      );
    } else if (isInserting) {
      context.missing(_likesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NewslettersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NewslettersTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      excerpt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}excerpt'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      heroImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hero_image_url'],
      )!,
      authorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_name'],
      )!,
      authorAvatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_avatar_url'],
      )!,
      publishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}published_at'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      readTimeMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}read_time_minutes'],
      )!,
      likes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}likes'],
      )!,
    );
  }

  @override
  $NewslettersTableTable createAlias(String alias) {
    return $NewslettersTableTable(attachedDatabase, alias);
  }
}

class NewslettersTableData extends DataClass
    implements Insertable<NewslettersTableData> {
  final int id;
  final String title;
  final String excerpt;
  final String body;
  final String heroImageUrl;
  final String authorName;
  final String authorAvatarUrl;
  final DateTime publishedAt;
  final String category;
  final int readTimeMinutes;
  final int likes;
  const NewslettersTableData({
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
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['excerpt'] = Variable<String>(excerpt);
    map['body'] = Variable<String>(body);
    map['hero_image_url'] = Variable<String>(heroImageUrl);
    map['author_name'] = Variable<String>(authorName);
    map['author_avatar_url'] = Variable<String>(authorAvatarUrl);
    map['published_at'] = Variable<DateTime>(publishedAt);
    map['category'] = Variable<String>(category);
    map['read_time_minutes'] = Variable<int>(readTimeMinutes);
    map['likes'] = Variable<int>(likes);
    return map;
  }

  NewslettersTableCompanion toCompanion(bool nullToAbsent) {
    return NewslettersTableCompanion(
      id: Value(id),
      title: Value(title),
      excerpt: Value(excerpt),
      body: Value(body),
      heroImageUrl: Value(heroImageUrl),
      authorName: Value(authorName),
      authorAvatarUrl: Value(authorAvatarUrl),
      publishedAt: Value(publishedAt),
      category: Value(category),
      readTimeMinutes: Value(readTimeMinutes),
      likes: Value(likes),
    );
  }

  factory NewslettersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NewslettersTableData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      excerpt: serializer.fromJson<String>(json['excerpt']),
      body: serializer.fromJson<String>(json['body']),
      heroImageUrl: serializer.fromJson<String>(json['heroImageUrl']),
      authorName: serializer.fromJson<String>(json['authorName']),
      authorAvatarUrl: serializer.fromJson<String>(json['authorAvatarUrl']),
      publishedAt: serializer.fromJson<DateTime>(json['publishedAt']),
      category: serializer.fromJson<String>(json['category']),
      readTimeMinutes: serializer.fromJson<int>(json['readTimeMinutes']),
      likes: serializer.fromJson<int>(json['likes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'excerpt': serializer.toJson<String>(excerpt),
      'body': serializer.toJson<String>(body),
      'heroImageUrl': serializer.toJson<String>(heroImageUrl),
      'authorName': serializer.toJson<String>(authorName),
      'authorAvatarUrl': serializer.toJson<String>(authorAvatarUrl),
      'publishedAt': serializer.toJson<DateTime>(publishedAt),
      'category': serializer.toJson<String>(category),
      'readTimeMinutes': serializer.toJson<int>(readTimeMinutes),
      'likes': serializer.toJson<int>(likes),
    };
  }

  NewslettersTableData copyWith({
    int? id,
    String? title,
    String? excerpt,
    String? body,
    String? heroImageUrl,
    String? authorName,
    String? authorAvatarUrl,
    DateTime? publishedAt,
    String? category,
    int? readTimeMinutes,
    int? likes,
  }) => NewslettersTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    excerpt: excerpt ?? this.excerpt,
    body: body ?? this.body,
    heroImageUrl: heroImageUrl ?? this.heroImageUrl,
    authorName: authorName ?? this.authorName,
    authorAvatarUrl: authorAvatarUrl ?? this.authorAvatarUrl,
    publishedAt: publishedAt ?? this.publishedAt,
    category: category ?? this.category,
    readTimeMinutes: readTimeMinutes ?? this.readTimeMinutes,
    likes: likes ?? this.likes,
  );
  NewslettersTableData copyWithCompanion(NewslettersTableCompanion data) {
    return NewslettersTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      excerpt: data.excerpt.present ? data.excerpt.value : this.excerpt,
      body: data.body.present ? data.body.value : this.body,
      heroImageUrl: data.heroImageUrl.present
          ? data.heroImageUrl.value
          : this.heroImageUrl,
      authorName: data.authorName.present
          ? data.authorName.value
          : this.authorName,
      authorAvatarUrl: data.authorAvatarUrl.present
          ? data.authorAvatarUrl.value
          : this.authorAvatarUrl,
      publishedAt: data.publishedAt.present
          ? data.publishedAt.value
          : this.publishedAt,
      category: data.category.present ? data.category.value : this.category,
      readTimeMinutes: data.readTimeMinutes.present
          ? data.readTimeMinutes.value
          : this.readTimeMinutes,
      likes: data.likes.present ? data.likes.value : this.likes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NewslettersTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('excerpt: $excerpt, ')
          ..write('body: $body, ')
          ..write('heroImageUrl: $heroImageUrl, ')
          ..write('authorName: $authorName, ')
          ..write('authorAvatarUrl: $authorAvatarUrl, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('category: $category, ')
          ..write('readTimeMinutes: $readTimeMinutes, ')
          ..write('likes: $likes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewslettersTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.excerpt == this.excerpt &&
          other.body == this.body &&
          other.heroImageUrl == this.heroImageUrl &&
          other.authorName == this.authorName &&
          other.authorAvatarUrl == this.authorAvatarUrl &&
          other.publishedAt == this.publishedAt &&
          other.category == this.category &&
          other.readTimeMinutes == this.readTimeMinutes &&
          other.likes == this.likes);
}

class NewslettersTableCompanion extends UpdateCompanion<NewslettersTableData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> excerpt;
  final Value<String> body;
  final Value<String> heroImageUrl;
  final Value<String> authorName;
  final Value<String> authorAvatarUrl;
  final Value<DateTime> publishedAt;
  final Value<String> category;
  final Value<int> readTimeMinutes;
  final Value<int> likes;
  const NewslettersTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.excerpt = const Value.absent(),
    this.body = const Value.absent(),
    this.heroImageUrl = const Value.absent(),
    this.authorName = const Value.absent(),
    this.authorAvatarUrl = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.category = const Value.absent(),
    this.readTimeMinutes = const Value.absent(),
    this.likes = const Value.absent(),
  });
  NewslettersTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String excerpt,
    this.body = const Value.absent(),
    this.heroImageUrl = const Value.absent(),
    required String authorName,
    required String authorAvatarUrl,
    required DateTime publishedAt,
    required String category,
    required int readTimeMinutes,
    required int likes,
  }) : title = Value(title),
       excerpt = Value(excerpt),
       authorName = Value(authorName),
       authorAvatarUrl = Value(authorAvatarUrl),
       publishedAt = Value(publishedAt),
       category = Value(category),
       readTimeMinutes = Value(readTimeMinutes),
       likes = Value(likes);
  static Insertable<NewslettersTableData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? excerpt,
    Expression<String>? body,
    Expression<String>? heroImageUrl,
    Expression<String>? authorName,
    Expression<String>? authorAvatarUrl,
    Expression<DateTime>? publishedAt,
    Expression<String>? category,
    Expression<int>? readTimeMinutes,
    Expression<int>? likes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (excerpt != null) 'excerpt': excerpt,
      if (body != null) 'body': body,
      if (heroImageUrl != null) 'hero_image_url': heroImageUrl,
      if (authorName != null) 'author_name': authorName,
      if (authorAvatarUrl != null) 'author_avatar_url': authorAvatarUrl,
      if (publishedAt != null) 'published_at': publishedAt,
      if (category != null) 'category': category,
      if (readTimeMinutes != null) 'read_time_minutes': readTimeMinutes,
      if (likes != null) 'likes': likes,
    });
  }

  NewslettersTableCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? excerpt,
    Value<String>? body,
    Value<String>? heroImageUrl,
    Value<String>? authorName,
    Value<String>? authorAvatarUrl,
    Value<DateTime>? publishedAt,
    Value<String>? category,
    Value<int>? readTimeMinutes,
    Value<int>? likes,
  }) {
    return NewslettersTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      excerpt: excerpt ?? this.excerpt,
      body: body ?? this.body,
      heroImageUrl: heroImageUrl ?? this.heroImageUrl,
      authorName: authorName ?? this.authorName,
      authorAvatarUrl: authorAvatarUrl ?? this.authorAvatarUrl,
      publishedAt: publishedAt ?? this.publishedAt,
      category: category ?? this.category,
      readTimeMinutes: readTimeMinutes ?? this.readTimeMinutes,
      likes: likes ?? this.likes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (excerpt.present) {
      map['excerpt'] = Variable<String>(excerpt.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (heroImageUrl.present) {
      map['hero_image_url'] = Variable<String>(heroImageUrl.value);
    }
    if (authorName.present) {
      map['author_name'] = Variable<String>(authorName.value);
    }
    if (authorAvatarUrl.present) {
      map['author_avatar_url'] = Variable<String>(authorAvatarUrl.value);
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<DateTime>(publishedAt.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (readTimeMinutes.present) {
      map['read_time_minutes'] = Variable<int>(readTimeMinutes.value);
    }
    if (likes.present) {
      map['likes'] = Variable<int>(likes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NewslettersTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('excerpt: $excerpt, ')
          ..write('body: $body, ')
          ..write('heroImageUrl: $heroImageUrl, ')
          ..write('authorName: $authorName, ')
          ..write('authorAvatarUrl: $authorAvatarUrl, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('category: $category, ')
          ..write('readTimeMinutes: $readTimeMinutes, ')
          ..write('likes: $likes')
          ..write(')'))
        .toString();
  }
}

class $EventsTableTable extends EventsTable
    with TableInfo<$EventsTableTable, EventsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EventsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startsAtMeta = const VerificationMeta(
    'startsAt',
  );
  @override
  late final GeneratedColumn<DateTime> startsAt = GeneratedColumn<DateTime>(
    'starts_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endsAtMeta = const VerificationMeta('endsAt');
  @override
  late final GeneratedColumn<DateTime> endsAt = GeneratedColumn<DateTime>(
    'ends_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heroImageUrlMeta = const VerificationMeta(
    'heroImageUrl',
  );
  @override
  late final GeneratedColumn<String> heroImageUrl = GeneratedColumn<String>(
    'hero_image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _attendeesCountMeta = const VerificationMeta(
    'attendeesCount',
  );
  @override
  late final GeneratedColumn<int> attendeesCount = GeneratedColumn<int>(
    'attendees_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _capacityMeta = const VerificationMeta(
    'capacity',
  );
  @override
  late final GeneratedColumn<int> capacity = GeneratedColumn<int>(
    'capacity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isRsvpdMeta = const VerificationMeta(
    'isRsvpd',
  );
  @override
  late final GeneratedColumn<bool> isRsvpd = GeneratedColumn<bool>(
    'is_rsvpd',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_rsvpd" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    location,
    startsAt,
    endsAt,
    heroImageUrl,
    attendeesCount,
    capacity,
    category,
    isRsvpd,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'events_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<EventsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('starts_at')) {
      context.handle(
        _startsAtMeta,
        startsAt.isAcceptableOrUnknown(data['starts_at']!, _startsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startsAtMeta);
    }
    if (data.containsKey('ends_at')) {
      context.handle(
        _endsAtMeta,
        endsAt.isAcceptableOrUnknown(data['ends_at']!, _endsAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endsAtMeta);
    }
    if (data.containsKey('hero_image_url')) {
      context.handle(
        _heroImageUrlMeta,
        heroImageUrl.isAcceptableOrUnknown(
          data['hero_image_url']!,
          _heroImageUrlMeta,
        ),
      );
    }
    if (data.containsKey('attendees_count')) {
      context.handle(
        _attendeesCountMeta,
        attendeesCount.isAcceptableOrUnknown(
          data['attendees_count']!,
          _attendeesCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attendeesCountMeta);
    }
    if (data.containsKey('capacity')) {
      context.handle(
        _capacityMeta,
        capacity.isAcceptableOrUnknown(data['capacity']!, _capacityMeta),
      );
    } else if (isInserting) {
      context.missing(_capacityMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('is_rsvpd')) {
      context.handle(
        _isRsvpdMeta,
        isRsvpd.isAcceptableOrUnknown(data['is_rsvpd']!, _isRsvpdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EventsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EventsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      startsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}starts_at'],
      )!,
      endsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ends_at'],
      )!,
      heroImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hero_image_url'],
      )!,
      attendeesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attendees_count'],
      )!,
      capacity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}capacity'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      isRsvpd: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_rsvpd'],
      )!,
    );
  }

  @override
  $EventsTableTable createAlias(String alias) {
    return $EventsTableTable(attachedDatabase, alias);
  }
}

class EventsTableData extends DataClass implements Insertable<EventsTableData> {
  final int id;
  final String title;
  final String description;
  final String location;
  final DateTime startsAt;
  final DateTime endsAt;
  final String heroImageUrl;
  final int attendeesCount;
  final int capacity;
  final String category;
  final bool isRsvpd;
  const EventsTableData({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.startsAt,
    required this.endsAt,
    required this.heroImageUrl,
    required this.attendeesCount,
    required this.capacity,
    required this.category,
    required this.isRsvpd,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['location'] = Variable<String>(location);
    map['starts_at'] = Variable<DateTime>(startsAt);
    map['ends_at'] = Variable<DateTime>(endsAt);
    map['hero_image_url'] = Variable<String>(heroImageUrl);
    map['attendees_count'] = Variable<int>(attendeesCount);
    map['capacity'] = Variable<int>(capacity);
    map['category'] = Variable<String>(category);
    map['is_rsvpd'] = Variable<bool>(isRsvpd);
    return map;
  }

  EventsTableCompanion toCompanion(bool nullToAbsent) {
    return EventsTableCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      location: Value(location),
      startsAt: Value(startsAt),
      endsAt: Value(endsAt),
      heroImageUrl: Value(heroImageUrl),
      attendeesCount: Value(attendeesCount),
      capacity: Value(capacity),
      category: Value(category),
      isRsvpd: Value(isRsvpd),
    );
  }

  factory EventsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EventsTableData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      location: serializer.fromJson<String>(json['location']),
      startsAt: serializer.fromJson<DateTime>(json['startsAt']),
      endsAt: serializer.fromJson<DateTime>(json['endsAt']),
      heroImageUrl: serializer.fromJson<String>(json['heroImageUrl']),
      attendeesCount: serializer.fromJson<int>(json['attendeesCount']),
      capacity: serializer.fromJson<int>(json['capacity']),
      category: serializer.fromJson<String>(json['category']),
      isRsvpd: serializer.fromJson<bool>(json['isRsvpd']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'location': serializer.toJson<String>(location),
      'startsAt': serializer.toJson<DateTime>(startsAt),
      'endsAt': serializer.toJson<DateTime>(endsAt),
      'heroImageUrl': serializer.toJson<String>(heroImageUrl),
      'attendeesCount': serializer.toJson<int>(attendeesCount),
      'capacity': serializer.toJson<int>(capacity),
      'category': serializer.toJson<String>(category),
      'isRsvpd': serializer.toJson<bool>(isRsvpd),
    };
  }

  EventsTableData copyWith({
    int? id,
    String? title,
    String? description,
    String? location,
    DateTime? startsAt,
    DateTime? endsAt,
    String? heroImageUrl,
    int? attendeesCount,
    int? capacity,
    String? category,
    bool? isRsvpd,
  }) => EventsTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    location: location ?? this.location,
    startsAt: startsAt ?? this.startsAt,
    endsAt: endsAt ?? this.endsAt,
    heroImageUrl: heroImageUrl ?? this.heroImageUrl,
    attendeesCount: attendeesCount ?? this.attendeesCount,
    capacity: capacity ?? this.capacity,
    category: category ?? this.category,
    isRsvpd: isRsvpd ?? this.isRsvpd,
  );
  EventsTableData copyWithCompanion(EventsTableCompanion data) {
    return EventsTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      location: data.location.present ? data.location.value : this.location,
      startsAt: data.startsAt.present ? data.startsAt.value : this.startsAt,
      endsAt: data.endsAt.present ? data.endsAt.value : this.endsAt,
      heroImageUrl: data.heroImageUrl.present
          ? data.heroImageUrl.value
          : this.heroImageUrl,
      attendeesCount: data.attendeesCount.present
          ? data.attendeesCount.value
          : this.attendeesCount,
      capacity: data.capacity.present ? data.capacity.value : this.capacity,
      category: data.category.present ? data.category.value : this.category,
      isRsvpd: data.isRsvpd.present ? data.isRsvpd.value : this.isRsvpd,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EventsTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('heroImageUrl: $heroImageUrl, ')
          ..write('attendeesCount: $attendeesCount, ')
          ..write('capacity: $capacity, ')
          ..write('category: $category, ')
          ..write('isRsvpd: $isRsvpd')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    description,
    location,
    startsAt,
    endsAt,
    heroImageUrl,
    attendeesCount,
    capacity,
    category,
    isRsvpd,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EventsTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.location == this.location &&
          other.startsAt == this.startsAt &&
          other.endsAt == this.endsAt &&
          other.heroImageUrl == this.heroImageUrl &&
          other.attendeesCount == this.attendeesCount &&
          other.capacity == this.capacity &&
          other.category == this.category &&
          other.isRsvpd == this.isRsvpd);
}

class EventsTableCompanion extends UpdateCompanion<EventsTableData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> location;
  final Value<DateTime> startsAt;
  final Value<DateTime> endsAt;
  final Value<String> heroImageUrl;
  final Value<int> attendeesCount;
  final Value<int> capacity;
  final Value<String> category;
  final Value<bool> isRsvpd;
  const EventsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.startsAt = const Value.absent(),
    this.endsAt = const Value.absent(),
    this.heroImageUrl = const Value.absent(),
    this.attendeesCount = const Value.absent(),
    this.capacity = const Value.absent(),
    this.category = const Value.absent(),
    this.isRsvpd = const Value.absent(),
  });
  EventsTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    required String location,
    required DateTime startsAt,
    required DateTime endsAt,
    this.heroImageUrl = const Value.absent(),
    required int attendeesCount,
    required int capacity,
    required String category,
    this.isRsvpd = const Value.absent(),
  }) : title = Value(title),
       location = Value(location),
       startsAt = Value(startsAt),
       endsAt = Value(endsAt),
       attendeesCount = Value(attendeesCount),
       capacity = Value(capacity),
       category = Value(category);
  static Insertable<EventsTableData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? location,
    Expression<DateTime>? startsAt,
    Expression<DateTime>? endsAt,
    Expression<String>? heroImageUrl,
    Expression<int>? attendeesCount,
    Expression<int>? capacity,
    Expression<String>? category,
    Expression<bool>? isRsvpd,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (location != null) 'location': location,
      if (startsAt != null) 'starts_at': startsAt,
      if (endsAt != null) 'ends_at': endsAt,
      if (heroImageUrl != null) 'hero_image_url': heroImageUrl,
      if (attendeesCount != null) 'attendees_count': attendeesCount,
      if (capacity != null) 'capacity': capacity,
      if (category != null) 'category': category,
      if (isRsvpd != null) 'is_rsvpd': isRsvpd,
    });
  }

  EventsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String>? location,
    Value<DateTime>? startsAt,
    Value<DateTime>? endsAt,
    Value<String>? heroImageUrl,
    Value<int>? attendeesCount,
    Value<int>? capacity,
    Value<String>? category,
    Value<bool>? isRsvpd,
  }) {
    return EventsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      heroImageUrl: heroImageUrl ?? this.heroImageUrl,
      attendeesCount: attendeesCount ?? this.attendeesCount,
      capacity: capacity ?? this.capacity,
      category: category ?? this.category,
      isRsvpd: isRsvpd ?? this.isRsvpd,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (startsAt.present) {
      map['starts_at'] = Variable<DateTime>(startsAt.value);
    }
    if (endsAt.present) {
      map['ends_at'] = Variable<DateTime>(endsAt.value);
    }
    if (heroImageUrl.present) {
      map['hero_image_url'] = Variable<String>(heroImageUrl.value);
    }
    if (attendeesCount.present) {
      map['attendees_count'] = Variable<int>(attendeesCount.value);
    }
    if (capacity.present) {
      map['capacity'] = Variable<int>(capacity.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (isRsvpd.present) {
      map['is_rsvpd'] = Variable<bool>(isRsvpd.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EventsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('startsAt: $startsAt, ')
          ..write('endsAt: $endsAt, ')
          ..write('heroImageUrl: $heroImageUrl, ')
          ..write('attendeesCount: $attendeesCount, ')
          ..write('capacity: $capacity, ')
          ..write('category: $category, ')
          ..write('isRsvpd: $isRsvpd')
          ..write(')'))
        .toString();
  }
}

class $BranchesTableTable extends BranchesTable
    with TableInfo<$BranchesTableTable, BranchesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BranchesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _regionMeta = const VerificationMeta('region');
  @override
  late final GeneratedColumn<String> region = GeneratedColumn<String>(
    'region',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _managerMeta = const VerificationMeta(
    'manager',
  );
  @override
  late final GeneratedColumn<String> manager = GeneratedColumn<String>(
    'manager',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employeeCountMeta = const VerificationMeta(
    'employeeCount',
  );
  @override
  late final GeneratedColumn<int> employeeCount = GeneratedColumn<int>(
    'employee_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _performanceScoreMeta = const VerificationMeta(
    'performanceScore',
  );
  @override
  late final GeneratedColumn<int> performanceScore = GeneratedColumn<int>(
    'performance_score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trendDirectionMeta = const VerificationMeta(
    'trendDirection',
  );
  @override
  late final GeneratedColumn<String> trendDirection = GeneratedColumn<String>(
    'trend_direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heroImageUrlMeta = const VerificationMeta(
    'heroImageUrl',
  );
  @override
  late final GeneratedColumn<String> heroImageUrl = GeneratedColumn<String>(
    'hero_image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    region,
    manager,
    employeeCount,
    performanceScore,
    trendDirection,
    heroImageUrl,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'branches_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BranchesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('region')) {
      context.handle(
        _regionMeta,
        region.isAcceptableOrUnknown(data['region']!, _regionMeta),
      );
    } else if (isInserting) {
      context.missing(_regionMeta);
    }
    if (data.containsKey('manager')) {
      context.handle(
        _managerMeta,
        manager.isAcceptableOrUnknown(data['manager']!, _managerMeta),
      );
    } else if (isInserting) {
      context.missing(_managerMeta);
    }
    if (data.containsKey('employee_count')) {
      context.handle(
        _employeeCountMeta,
        employeeCount.isAcceptableOrUnknown(
          data['employee_count']!,
          _employeeCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeCountMeta);
    }
    if (data.containsKey('performance_score')) {
      context.handle(
        _performanceScoreMeta,
        performanceScore.isAcceptableOrUnknown(
          data['performance_score']!,
          _performanceScoreMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_performanceScoreMeta);
    }
    if (data.containsKey('trend_direction')) {
      context.handle(
        _trendDirectionMeta,
        trendDirection.isAcceptableOrUnknown(
          data['trend_direction']!,
          _trendDirectionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trendDirectionMeta);
    }
    if (data.containsKey('hero_image_url')) {
      context.handle(
        _heroImageUrlMeta,
        heroImageUrl.isAcceptableOrUnknown(
          data['hero_image_url']!,
          _heroImageUrlMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BranchesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BranchesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      region: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region'],
      )!,
      manager: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manager'],
      )!,
      employeeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_count'],
      )!,
      performanceScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}performance_score'],
      )!,
      trendDirection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trend_direction'],
      )!,
      heroImageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hero_image_url'],
      )!,
    );
  }

  @override
  $BranchesTableTable createAlias(String alias) {
    return $BranchesTableTable(attachedDatabase, alias);
  }
}

class BranchesTableData extends DataClass
    implements Insertable<BranchesTableData> {
  final int id;
  final String name;
  final String region;
  final String manager;
  final int employeeCount;
  final int performanceScore;
  final String trendDirection;
  final String heroImageUrl;
  const BranchesTableData({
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
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['region'] = Variable<String>(region);
    map['manager'] = Variable<String>(manager);
    map['employee_count'] = Variable<int>(employeeCount);
    map['performance_score'] = Variable<int>(performanceScore);
    map['trend_direction'] = Variable<String>(trendDirection);
    map['hero_image_url'] = Variable<String>(heroImageUrl);
    return map;
  }

  BranchesTableCompanion toCompanion(bool nullToAbsent) {
    return BranchesTableCompanion(
      id: Value(id),
      name: Value(name),
      region: Value(region),
      manager: Value(manager),
      employeeCount: Value(employeeCount),
      performanceScore: Value(performanceScore),
      trendDirection: Value(trendDirection),
      heroImageUrl: Value(heroImageUrl),
    );
  }

  factory BranchesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BranchesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      region: serializer.fromJson<String>(json['region']),
      manager: serializer.fromJson<String>(json['manager']),
      employeeCount: serializer.fromJson<int>(json['employeeCount']),
      performanceScore: serializer.fromJson<int>(json['performanceScore']),
      trendDirection: serializer.fromJson<String>(json['trendDirection']),
      heroImageUrl: serializer.fromJson<String>(json['heroImageUrl']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'region': serializer.toJson<String>(region),
      'manager': serializer.toJson<String>(manager),
      'employeeCount': serializer.toJson<int>(employeeCount),
      'performanceScore': serializer.toJson<int>(performanceScore),
      'trendDirection': serializer.toJson<String>(trendDirection),
      'heroImageUrl': serializer.toJson<String>(heroImageUrl),
    };
  }

  BranchesTableData copyWith({
    int? id,
    String? name,
    String? region,
    String? manager,
    int? employeeCount,
    int? performanceScore,
    String? trendDirection,
    String? heroImageUrl,
  }) => BranchesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    region: region ?? this.region,
    manager: manager ?? this.manager,
    employeeCount: employeeCount ?? this.employeeCount,
    performanceScore: performanceScore ?? this.performanceScore,
    trendDirection: trendDirection ?? this.trendDirection,
    heroImageUrl: heroImageUrl ?? this.heroImageUrl,
  );
  BranchesTableData copyWithCompanion(BranchesTableCompanion data) {
    return BranchesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      region: data.region.present ? data.region.value : this.region,
      manager: data.manager.present ? data.manager.value : this.manager,
      employeeCount: data.employeeCount.present
          ? data.employeeCount.value
          : this.employeeCount,
      performanceScore: data.performanceScore.present
          ? data.performanceScore.value
          : this.performanceScore,
      trendDirection: data.trendDirection.present
          ? data.trendDirection.value
          : this.trendDirection,
      heroImageUrl: data.heroImageUrl.present
          ? data.heroImageUrl.value
          : this.heroImageUrl,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BranchesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('region: $region, ')
          ..write('manager: $manager, ')
          ..write('employeeCount: $employeeCount, ')
          ..write('performanceScore: $performanceScore, ')
          ..write('trendDirection: $trendDirection, ')
          ..write('heroImageUrl: $heroImageUrl')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    region,
    manager,
    employeeCount,
    performanceScore,
    trendDirection,
    heroImageUrl,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BranchesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.region == this.region &&
          other.manager == this.manager &&
          other.employeeCount == this.employeeCount &&
          other.performanceScore == this.performanceScore &&
          other.trendDirection == this.trendDirection &&
          other.heroImageUrl == this.heroImageUrl);
}

class BranchesTableCompanion extends UpdateCompanion<BranchesTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> region;
  final Value<String> manager;
  final Value<int> employeeCount;
  final Value<int> performanceScore;
  final Value<String> trendDirection;
  final Value<String> heroImageUrl;
  const BranchesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.region = const Value.absent(),
    this.manager = const Value.absent(),
    this.employeeCount = const Value.absent(),
    this.performanceScore = const Value.absent(),
    this.trendDirection = const Value.absent(),
    this.heroImageUrl = const Value.absent(),
  });
  BranchesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String region,
    required String manager,
    required int employeeCount,
    required int performanceScore,
    required String trendDirection,
    this.heroImageUrl = const Value.absent(),
  }) : name = Value(name),
       region = Value(region),
       manager = Value(manager),
       employeeCount = Value(employeeCount),
       performanceScore = Value(performanceScore),
       trendDirection = Value(trendDirection);
  static Insertable<BranchesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? region,
    Expression<String>? manager,
    Expression<int>? employeeCount,
    Expression<int>? performanceScore,
    Expression<String>? trendDirection,
    Expression<String>? heroImageUrl,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (region != null) 'region': region,
      if (manager != null) 'manager': manager,
      if (employeeCount != null) 'employee_count': employeeCount,
      if (performanceScore != null) 'performance_score': performanceScore,
      if (trendDirection != null) 'trend_direction': trendDirection,
      if (heroImageUrl != null) 'hero_image_url': heroImageUrl,
    });
  }

  BranchesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? region,
    Value<String>? manager,
    Value<int>? employeeCount,
    Value<int>? performanceScore,
    Value<String>? trendDirection,
    Value<String>? heroImageUrl,
  }) {
    return BranchesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      region: region ?? this.region,
      manager: manager ?? this.manager,
      employeeCount: employeeCount ?? this.employeeCount,
      performanceScore: performanceScore ?? this.performanceScore,
      trendDirection: trendDirection ?? this.trendDirection,
      heroImageUrl: heroImageUrl ?? this.heroImageUrl,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (region.present) {
      map['region'] = Variable<String>(region.value);
    }
    if (manager.present) {
      map['manager'] = Variable<String>(manager.value);
    }
    if (employeeCount.present) {
      map['employee_count'] = Variable<int>(employeeCount.value);
    }
    if (performanceScore.present) {
      map['performance_score'] = Variable<int>(performanceScore.value);
    }
    if (trendDirection.present) {
      map['trend_direction'] = Variable<String>(trendDirection.value);
    }
    if (heroImageUrl.present) {
      map['hero_image_url'] = Variable<String>(heroImageUrl.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BranchesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('region: $region, ')
          ..write('manager: $manager, ')
          ..write('employeeCount: $employeeCount, ')
          ..write('performanceScore: $performanceScore, ')
          ..write('trendDirection: $trendDirection, ')
          ..write('heroImageUrl: $heroImageUrl')
          ..write(')'))
        .toString();
  }
}

class $RecognitionsTableTable extends RecognitionsTable
    with TableInfo<$RecognitionsTableTable, RecognitionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecognitionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _employeeNameMeta = const VerificationMeta(
    'employeeName',
  );
  @override
  late final GeneratedColumn<String> employeeName = GeneratedColumn<String>(
    'employee_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photoUrlMeta = const VerificationMeta(
    'photoUrl',
  );
  @override
  late final GeneratedColumn<String> photoUrl = GeneratedColumn<String>(
    'photo_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthlyPointsMeta = const VerificationMeta(
    'monthlyPoints',
  );
  @override
  late final GeneratedColumn<int> monthlyPoints = GeneratedColumn<int>(
    'monthly_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _achievementMeta = const VerificationMeta(
    'achievement',
  );
  @override
  late final GeneratedColumn<String> achievement = GeneratedColumn<String>(
    'achievement',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    employeeName,
    role,
    branch,
    photoUrl,
    monthlyPoints,
    achievement,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recognitions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecognitionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_name')) {
      context.handle(
        _employeeNameMeta,
        employeeName.isAcceptableOrUnknown(
          data['employee_name']!,
          _employeeNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeNameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('photo_url')) {
      context.handle(
        _photoUrlMeta,
        photoUrl.isAcceptableOrUnknown(data['photo_url']!, _photoUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_photoUrlMeta);
    }
    if (data.containsKey('monthly_points')) {
      context.handle(
        _monthlyPointsMeta,
        monthlyPoints.isAcceptableOrUnknown(
          data['monthly_points']!,
          _monthlyPointsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthlyPointsMeta);
    }
    if (data.containsKey('achievement')) {
      context.handle(
        _achievementMeta,
        achievement.isAcceptableOrUnknown(
          data['achievement']!,
          _achievementMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_achievementMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecognitionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecognitionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      )!,
      photoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_url'],
      )!,
      monthlyPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}monthly_points'],
      )!,
      achievement: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achievement'],
      )!,
    );
  }

  @override
  $RecognitionsTableTable createAlias(String alias) {
    return $RecognitionsTableTable(attachedDatabase, alias);
  }
}

class RecognitionsTableData extends DataClass
    implements Insertable<RecognitionsTableData> {
  final int id;
  final String employeeName;
  final String role;
  final String branch;
  final String photoUrl;
  final int monthlyPoints;
  final String achievement;
  const RecognitionsTableData({
    required this.id,
    required this.employeeName,
    required this.role,
    required this.branch,
    required this.photoUrl,
    required this.monthlyPoints,
    required this.achievement,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['employee_name'] = Variable<String>(employeeName);
    map['role'] = Variable<String>(role);
    map['branch'] = Variable<String>(branch);
    map['photo_url'] = Variable<String>(photoUrl);
    map['monthly_points'] = Variable<int>(monthlyPoints);
    map['achievement'] = Variable<String>(achievement);
    return map;
  }

  RecognitionsTableCompanion toCompanion(bool nullToAbsent) {
    return RecognitionsTableCompanion(
      id: Value(id),
      employeeName: Value(employeeName),
      role: Value(role),
      branch: Value(branch),
      photoUrl: Value(photoUrl),
      monthlyPoints: Value(monthlyPoints),
      achievement: Value(achievement),
    );
  }

  factory RecognitionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecognitionsTableData(
      id: serializer.fromJson<int>(json['id']),
      employeeName: serializer.fromJson<String>(json['employeeName']),
      role: serializer.fromJson<String>(json['role']),
      branch: serializer.fromJson<String>(json['branch']),
      photoUrl: serializer.fromJson<String>(json['photoUrl']),
      monthlyPoints: serializer.fromJson<int>(json['monthlyPoints']),
      achievement: serializer.fromJson<String>(json['achievement']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'employeeName': serializer.toJson<String>(employeeName),
      'role': serializer.toJson<String>(role),
      'branch': serializer.toJson<String>(branch),
      'photoUrl': serializer.toJson<String>(photoUrl),
      'monthlyPoints': serializer.toJson<int>(monthlyPoints),
      'achievement': serializer.toJson<String>(achievement),
    };
  }

  RecognitionsTableData copyWith({
    int? id,
    String? employeeName,
    String? role,
    String? branch,
    String? photoUrl,
    int? monthlyPoints,
    String? achievement,
  }) => RecognitionsTableData(
    id: id ?? this.id,
    employeeName: employeeName ?? this.employeeName,
    role: role ?? this.role,
    branch: branch ?? this.branch,
    photoUrl: photoUrl ?? this.photoUrl,
    monthlyPoints: monthlyPoints ?? this.monthlyPoints,
    achievement: achievement ?? this.achievement,
  );
  RecognitionsTableData copyWithCompanion(RecognitionsTableCompanion data) {
    return RecognitionsTableData(
      id: data.id.present ? data.id.value : this.id,
      employeeName: data.employeeName.present
          ? data.employeeName.value
          : this.employeeName,
      role: data.role.present ? data.role.value : this.role,
      branch: data.branch.present ? data.branch.value : this.branch,
      photoUrl: data.photoUrl.present ? data.photoUrl.value : this.photoUrl,
      monthlyPoints: data.monthlyPoints.present
          ? data.monthlyPoints.value
          : this.monthlyPoints,
      achievement: data.achievement.present
          ? data.achievement.value
          : this.achievement,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecognitionsTableData(')
          ..write('id: $id, ')
          ..write('employeeName: $employeeName, ')
          ..write('role: $role, ')
          ..write('branch: $branch, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('monthlyPoints: $monthlyPoints, ')
          ..write('achievement: $achievement')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    employeeName,
    role,
    branch,
    photoUrl,
    monthlyPoints,
    achievement,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecognitionsTableData &&
          other.id == this.id &&
          other.employeeName == this.employeeName &&
          other.role == this.role &&
          other.branch == this.branch &&
          other.photoUrl == this.photoUrl &&
          other.monthlyPoints == this.monthlyPoints &&
          other.achievement == this.achievement);
}

class RecognitionsTableCompanion
    extends UpdateCompanion<RecognitionsTableData> {
  final Value<int> id;
  final Value<String> employeeName;
  final Value<String> role;
  final Value<String> branch;
  final Value<String> photoUrl;
  final Value<int> monthlyPoints;
  final Value<String> achievement;
  const RecognitionsTableCompanion({
    this.id = const Value.absent(),
    this.employeeName = const Value.absent(),
    this.role = const Value.absent(),
    this.branch = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.monthlyPoints = const Value.absent(),
    this.achievement = const Value.absent(),
  });
  RecognitionsTableCompanion.insert({
    this.id = const Value.absent(),
    required String employeeName,
    required String role,
    required String branch,
    required String photoUrl,
    required int monthlyPoints,
    required String achievement,
  }) : employeeName = Value(employeeName),
       role = Value(role),
       branch = Value(branch),
       photoUrl = Value(photoUrl),
       monthlyPoints = Value(monthlyPoints),
       achievement = Value(achievement);
  static Insertable<RecognitionsTableData> custom({
    Expression<int>? id,
    Expression<String>? employeeName,
    Expression<String>? role,
    Expression<String>? branch,
    Expression<String>? photoUrl,
    Expression<int>? monthlyPoints,
    Expression<String>? achievement,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (employeeName != null) 'employee_name': employeeName,
      if (role != null) 'role': role,
      if (branch != null) 'branch': branch,
      if (photoUrl != null) 'photo_url': photoUrl,
      if (monthlyPoints != null) 'monthly_points': monthlyPoints,
      if (achievement != null) 'achievement': achievement,
    });
  }

  RecognitionsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? employeeName,
    Value<String>? role,
    Value<String>? branch,
    Value<String>? photoUrl,
    Value<int>? monthlyPoints,
    Value<String>? achievement,
  }) {
    return RecognitionsTableCompanion(
      id: id ?? this.id,
      employeeName: employeeName ?? this.employeeName,
      role: role ?? this.role,
      branch: branch ?? this.branch,
      photoUrl: photoUrl ?? this.photoUrl,
      monthlyPoints: monthlyPoints ?? this.monthlyPoints,
      achievement: achievement ?? this.achievement,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeName.present) {
      map['employee_name'] = Variable<String>(employeeName.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (photoUrl.present) {
      map['photo_url'] = Variable<String>(photoUrl.value);
    }
    if (monthlyPoints.present) {
      map['monthly_points'] = Variable<int>(monthlyPoints.value);
    }
    if (achievement.present) {
      map['achievement'] = Variable<String>(achievement.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecognitionsTableCompanion(')
          ..write('id: $id, ')
          ..write('employeeName: $employeeName, ')
          ..write('role: $role, ')
          ..write('branch: $branch, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('monthlyPoints: $monthlyPoints, ')
          ..write('achievement: $achievement')
          ..write(')'))
        .toString();
  }
}

class $ShoutOutsTableTable extends ShoutOutsTable
    with TableInfo<$ShoutOutsTableTable, ShoutOutsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShoutOutsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fromNameMeta = const VerificationMeta(
    'fromName',
  );
  @override
  late final GeneratedColumn<String> fromName = GeneratedColumn<String>(
    'from_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toEmployeeIdMeta = const VerificationMeta(
    'toEmployeeId',
  );
  @override
  late final GeneratedColumn<int> toEmployeeId = GeneratedColumn<int>(
    'to_employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toNameMeta = const VerificationMeta('toName');
  @override
  late final GeneratedColumn<String> toName = GeneratedColumn<String>(
    'to_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sentAtMeta = const VerificationMeta('sentAt');
  @override
  late final GeneratedColumn<DateTime> sentAt = GeneratedColumn<DateTime>(
    'sent_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fromName,
    toEmployeeId,
    toName,
    message,
    sentAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shout_outs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShoutOutsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('from_name')) {
      context.handle(
        _fromNameMeta,
        fromName.isAcceptableOrUnknown(data['from_name']!, _fromNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fromNameMeta);
    }
    if (data.containsKey('to_employee_id')) {
      context.handle(
        _toEmployeeIdMeta,
        toEmployeeId.isAcceptableOrUnknown(
          data['to_employee_id']!,
          _toEmployeeIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_toEmployeeIdMeta);
    }
    if (data.containsKey('to_name')) {
      context.handle(
        _toNameMeta,
        toName.isAcceptableOrUnknown(data['to_name']!, _toNameMeta),
      );
    } else if (isInserting) {
      context.missing(_toNameMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('sent_at')) {
      context.handle(
        _sentAtMeta,
        sentAt.isAcceptableOrUnknown(data['sent_at']!, _sentAtMeta),
      );
    } else if (isInserting) {
      context.missing(_sentAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShoutOutsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShoutOutsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fromName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}from_name'],
      )!,
      toEmployeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}to_employee_id'],
      )!,
      toName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}to_name'],
      )!,
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      sentAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sent_at'],
      )!,
    );
  }

  @override
  $ShoutOutsTableTable createAlias(String alias) {
    return $ShoutOutsTableTable(attachedDatabase, alias);
  }
}

class ShoutOutsTableData extends DataClass
    implements Insertable<ShoutOutsTableData> {
  final int id;
  final String fromName;
  final int toEmployeeId;
  final String toName;
  final String message;
  final DateTime sentAt;
  const ShoutOutsTableData({
    required this.id,
    required this.fromName,
    required this.toEmployeeId,
    required this.toName,
    required this.message,
    required this.sentAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['from_name'] = Variable<String>(fromName);
    map['to_employee_id'] = Variable<int>(toEmployeeId);
    map['to_name'] = Variable<String>(toName);
    map['message'] = Variable<String>(message);
    map['sent_at'] = Variable<DateTime>(sentAt);
    return map;
  }

  ShoutOutsTableCompanion toCompanion(bool nullToAbsent) {
    return ShoutOutsTableCompanion(
      id: Value(id),
      fromName: Value(fromName),
      toEmployeeId: Value(toEmployeeId),
      toName: Value(toName),
      message: Value(message),
      sentAt: Value(sentAt),
    );
  }

  factory ShoutOutsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShoutOutsTableData(
      id: serializer.fromJson<int>(json['id']),
      fromName: serializer.fromJson<String>(json['fromName']),
      toEmployeeId: serializer.fromJson<int>(json['toEmployeeId']),
      toName: serializer.fromJson<String>(json['toName']),
      message: serializer.fromJson<String>(json['message']),
      sentAt: serializer.fromJson<DateTime>(json['sentAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fromName': serializer.toJson<String>(fromName),
      'toEmployeeId': serializer.toJson<int>(toEmployeeId),
      'toName': serializer.toJson<String>(toName),
      'message': serializer.toJson<String>(message),
      'sentAt': serializer.toJson<DateTime>(sentAt),
    };
  }

  ShoutOutsTableData copyWith({
    int? id,
    String? fromName,
    int? toEmployeeId,
    String? toName,
    String? message,
    DateTime? sentAt,
  }) => ShoutOutsTableData(
    id: id ?? this.id,
    fromName: fromName ?? this.fromName,
    toEmployeeId: toEmployeeId ?? this.toEmployeeId,
    toName: toName ?? this.toName,
    message: message ?? this.message,
    sentAt: sentAt ?? this.sentAt,
  );
  ShoutOutsTableData copyWithCompanion(ShoutOutsTableCompanion data) {
    return ShoutOutsTableData(
      id: data.id.present ? data.id.value : this.id,
      fromName: data.fromName.present ? data.fromName.value : this.fromName,
      toEmployeeId: data.toEmployeeId.present
          ? data.toEmployeeId.value
          : this.toEmployeeId,
      toName: data.toName.present ? data.toName.value : this.toName,
      message: data.message.present ? data.message.value : this.message,
      sentAt: data.sentAt.present ? data.sentAt.value : this.sentAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShoutOutsTableData(')
          ..write('id: $id, ')
          ..write('fromName: $fromName, ')
          ..write('toEmployeeId: $toEmployeeId, ')
          ..write('toName: $toName, ')
          ..write('message: $message, ')
          ..write('sentAt: $sentAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, fromName, toEmployeeId, toName, message, sentAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShoutOutsTableData &&
          other.id == this.id &&
          other.fromName == this.fromName &&
          other.toEmployeeId == this.toEmployeeId &&
          other.toName == this.toName &&
          other.message == this.message &&
          other.sentAt == this.sentAt);
}

class ShoutOutsTableCompanion extends UpdateCompanion<ShoutOutsTableData> {
  final Value<int> id;
  final Value<String> fromName;
  final Value<int> toEmployeeId;
  final Value<String> toName;
  final Value<String> message;
  final Value<DateTime> sentAt;
  const ShoutOutsTableCompanion({
    this.id = const Value.absent(),
    this.fromName = const Value.absent(),
    this.toEmployeeId = const Value.absent(),
    this.toName = const Value.absent(),
    this.message = const Value.absent(),
    this.sentAt = const Value.absent(),
  });
  ShoutOutsTableCompanion.insert({
    this.id = const Value.absent(),
    required String fromName,
    required int toEmployeeId,
    required String toName,
    required String message,
    required DateTime sentAt,
  }) : fromName = Value(fromName),
       toEmployeeId = Value(toEmployeeId),
       toName = Value(toName),
       message = Value(message),
       sentAt = Value(sentAt);
  static Insertable<ShoutOutsTableData> custom({
    Expression<int>? id,
    Expression<String>? fromName,
    Expression<int>? toEmployeeId,
    Expression<String>? toName,
    Expression<String>? message,
    Expression<DateTime>? sentAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fromName != null) 'from_name': fromName,
      if (toEmployeeId != null) 'to_employee_id': toEmployeeId,
      if (toName != null) 'to_name': toName,
      if (message != null) 'message': message,
      if (sentAt != null) 'sent_at': sentAt,
    });
  }

  ShoutOutsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? fromName,
    Value<int>? toEmployeeId,
    Value<String>? toName,
    Value<String>? message,
    Value<DateTime>? sentAt,
  }) {
    return ShoutOutsTableCompanion(
      id: id ?? this.id,
      fromName: fromName ?? this.fromName,
      toEmployeeId: toEmployeeId ?? this.toEmployeeId,
      toName: toName ?? this.toName,
      message: message ?? this.message,
      sentAt: sentAt ?? this.sentAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fromName.present) {
      map['from_name'] = Variable<String>(fromName.value);
    }
    if (toEmployeeId.present) {
      map['to_employee_id'] = Variable<int>(toEmployeeId.value);
    }
    if (toName.present) {
      map['to_name'] = Variable<String>(toName.value);
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (sentAt.present) {
      map['sent_at'] = Variable<DateTime>(sentAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShoutOutsTableCompanion(')
          ..write('id: $id, ')
          ..write('fromName: $fromName, ')
          ..write('toEmployeeId: $toEmployeeId, ')
          ..write('toName: $toName, ')
          ..write('message: $message, ')
          ..write('sentAt: $sentAt')
          ..write(')'))
        .toString();
  }
}

class $EmployeesTableTable extends EmployeesTable
    with TableInfo<$EmployeesTableTable, EmployeesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmployeesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _branchMeta = const VerificationMeta('branch');
  @override
  late final GeneratedColumn<String> branch = GeneratedColumn<String>(
    'branch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarUrlMeta = const VerificationMeta(
    'avatarUrl',
  );
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
    'avatar_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _joinedDateMeta = const VerificationMeta(
    'joinedDate',
  );
  @override
  late final GeneratedColumn<DateTime> joinedDate = GeneratedColumn<DateTime>(
    'joined_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bioMeta = const VerificationMeta('bio');
  @override
  late final GeneratedColumn<String> bio = GeneratedColumn<String>(
    'bio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isHrbpMeta = const VerificationMeta('isHrbp');
  @override
  late final GeneratedColumn<bool> isHrbp = GeneratedColumn<bool>(
    'is_hrbp',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_hrbp" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _departmentMeta = const VerificationMeta(
    'department',
  );
  @override
  late final GeneratedColumn<String> department = GeneratedColumn<String>(
    'department',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reportsToIdMeta = const VerificationMeta(
    'reportsToId',
  );
  @override
  late final GeneratedColumn<int> reportsToId = GeneratedColumn<int>(
    'reports_to_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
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
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'employees_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmployeesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('branch')) {
      context.handle(
        _branchMeta,
        branch.isAcceptableOrUnknown(data['branch']!, _branchMeta),
      );
    } else if (isInserting) {
      context.missing(_branchMeta);
    }
    if (data.containsKey('avatar_url')) {
      context.handle(
        _avatarUrlMeta,
        avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_avatarUrlMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('joined_date')) {
      context.handle(
        _joinedDateMeta,
        joinedDate.isAcceptableOrUnknown(data['joined_date']!, _joinedDateMeta),
      );
    } else if (isInserting) {
      context.missing(_joinedDateMeta);
    }
    if (data.containsKey('bio')) {
      context.handle(
        _bioMeta,
        bio.isAcceptableOrUnknown(data['bio']!, _bioMeta),
      );
    }
    if (data.containsKey('is_hrbp')) {
      context.handle(
        _isHrbpMeta,
        isHrbp.isAcceptableOrUnknown(data['is_hrbp']!, _isHrbpMeta),
      );
    }
    if (data.containsKey('department')) {
      context.handle(
        _departmentMeta,
        department.isAcceptableOrUnknown(data['department']!, _departmentMeta),
      );
    } else if (isInserting) {
      context.missing(_departmentMeta);
    }
    if (data.containsKey('reports_to_id')) {
      context.handle(
        _reportsToIdMeta,
        reportsToId.isAcceptableOrUnknown(
          data['reports_to_id']!,
          _reportsToIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmployeesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmployeesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      branch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}branch'],
      )!,
      avatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_url'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      joinedDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}joined_date'],
      )!,
      bio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bio'],
      )!,
      isHrbp: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_hrbp'],
      )!,
      department: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}department'],
      )!,
      reportsToId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reports_to_id'],
      ),
    );
  }

  @override
  $EmployeesTableTable createAlias(String alias) {
    return $EmployeesTableTable(attachedDatabase, alias);
  }
}

class EmployeesTableData extends DataClass
    implements Insertable<EmployeesTableData> {
  final int id;
  final String name;
  final String role;
  final String branch;
  final String avatarUrl;
  final String email;
  final String phone;
  final DateTime joinedDate;
  final String bio;
  final bool isHrbp;
  final String department;
  final int? reportsToId;
  const EmployeesTableData({
    required this.id,
    required this.name,
    required this.role,
    required this.branch,
    required this.avatarUrl,
    required this.email,
    required this.phone,
    required this.joinedDate,
    required this.bio,
    required this.isHrbp,
    required this.department,
    this.reportsToId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['role'] = Variable<String>(role);
    map['branch'] = Variable<String>(branch);
    map['avatar_url'] = Variable<String>(avatarUrl);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    map['joined_date'] = Variable<DateTime>(joinedDate);
    map['bio'] = Variable<String>(bio);
    map['is_hrbp'] = Variable<bool>(isHrbp);
    map['department'] = Variable<String>(department);
    if (!nullToAbsent || reportsToId != null) {
      map['reports_to_id'] = Variable<int>(reportsToId);
    }
    return map;
  }

  EmployeesTableCompanion toCompanion(bool nullToAbsent) {
    return EmployeesTableCompanion(
      id: Value(id),
      name: Value(name),
      role: Value(role),
      branch: Value(branch),
      avatarUrl: Value(avatarUrl),
      email: Value(email),
      phone: Value(phone),
      joinedDate: Value(joinedDate),
      bio: Value(bio),
      isHrbp: Value(isHrbp),
      department: Value(department),
      reportsToId: reportsToId == null && nullToAbsent
          ? const Value.absent()
          : Value(reportsToId),
    );
  }

  factory EmployeesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmployeesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      role: serializer.fromJson<String>(json['role']),
      branch: serializer.fromJson<String>(json['branch']),
      avatarUrl: serializer.fromJson<String>(json['avatarUrl']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      joinedDate: serializer.fromJson<DateTime>(json['joinedDate']),
      bio: serializer.fromJson<String>(json['bio']),
      isHrbp: serializer.fromJson<bool>(json['isHrbp']),
      department: serializer.fromJson<String>(json['department']),
      reportsToId: serializer.fromJson<int?>(json['reportsToId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'role': serializer.toJson<String>(role),
      'branch': serializer.toJson<String>(branch),
      'avatarUrl': serializer.toJson<String>(avatarUrl),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'joinedDate': serializer.toJson<DateTime>(joinedDate),
      'bio': serializer.toJson<String>(bio),
      'isHrbp': serializer.toJson<bool>(isHrbp),
      'department': serializer.toJson<String>(department),
      'reportsToId': serializer.toJson<int?>(reportsToId),
    };
  }

  EmployeesTableData copyWith({
    int? id,
    String? name,
    String? role,
    String? branch,
    String? avatarUrl,
    String? email,
    String? phone,
    DateTime? joinedDate,
    String? bio,
    bool? isHrbp,
    String? department,
    Value<int?> reportsToId = const Value.absent(),
  }) => EmployeesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    role: role ?? this.role,
    branch: branch ?? this.branch,
    avatarUrl: avatarUrl ?? this.avatarUrl,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    joinedDate: joinedDate ?? this.joinedDate,
    bio: bio ?? this.bio,
    isHrbp: isHrbp ?? this.isHrbp,
    department: department ?? this.department,
    reportsToId: reportsToId.present ? reportsToId.value : this.reportsToId,
  );
  EmployeesTableData copyWithCompanion(EmployeesTableCompanion data) {
    return EmployeesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      role: data.role.present ? data.role.value : this.role,
      branch: data.branch.present ? data.branch.value : this.branch,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      joinedDate: data.joinedDate.present
          ? data.joinedDate.value
          : this.joinedDate,
      bio: data.bio.present ? data.bio.value : this.bio,
      isHrbp: data.isHrbp.present ? data.isHrbp.value : this.isHrbp,
      department: data.department.present
          ? data.department.value
          : this.department,
      reportsToId: data.reportsToId.present
          ? data.reportsToId.value
          : this.reportsToId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmployeesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('branch: $branch, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('joinedDate: $joinedDate, ')
          ..write('bio: $bio, ')
          ..write('isHrbp: $isHrbp, ')
          ..write('department: $department, ')
          ..write('reportsToId: $reportsToId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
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
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmployeesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.role == this.role &&
          other.branch == this.branch &&
          other.avatarUrl == this.avatarUrl &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.joinedDate == this.joinedDate &&
          other.bio == this.bio &&
          other.isHrbp == this.isHrbp &&
          other.department == this.department &&
          other.reportsToId == this.reportsToId);
}

class EmployeesTableCompanion extends UpdateCompanion<EmployeesTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> role;
  final Value<String> branch;
  final Value<String> avatarUrl;
  final Value<String> email;
  final Value<String> phone;
  final Value<DateTime> joinedDate;
  final Value<String> bio;
  final Value<bool> isHrbp;
  final Value<String> department;
  final Value<int?> reportsToId;
  const EmployeesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.role = const Value.absent(),
    this.branch = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.joinedDate = const Value.absent(),
    this.bio = const Value.absent(),
    this.isHrbp = const Value.absent(),
    this.department = const Value.absent(),
    this.reportsToId = const Value.absent(),
  });
  EmployeesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String role,
    required String branch,
    required String avatarUrl,
    required String email,
    required String phone,
    required DateTime joinedDate,
    this.bio = const Value.absent(),
    this.isHrbp = const Value.absent(),
    required String department,
    this.reportsToId = const Value.absent(),
  }) : name = Value(name),
       role = Value(role),
       branch = Value(branch),
       avatarUrl = Value(avatarUrl),
       email = Value(email),
       phone = Value(phone),
       joinedDate = Value(joinedDate),
       department = Value(department);
  static Insertable<EmployeesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? role,
    Expression<String>? branch,
    Expression<String>? avatarUrl,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<DateTime>? joinedDate,
    Expression<String>? bio,
    Expression<bool>? isHrbp,
    Expression<String>? department,
    Expression<int>? reportsToId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (role != null) 'role': role,
      if (branch != null) 'branch': branch,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (joinedDate != null) 'joined_date': joinedDate,
      if (bio != null) 'bio': bio,
      if (isHrbp != null) 'is_hrbp': isHrbp,
      if (department != null) 'department': department,
      if (reportsToId != null) 'reports_to_id': reportsToId,
    });
  }

  EmployeesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? role,
    Value<String>? branch,
    Value<String>? avatarUrl,
    Value<String>? email,
    Value<String>? phone,
    Value<DateTime>? joinedDate,
    Value<String>? bio,
    Value<bool>? isHrbp,
    Value<String>? department,
    Value<int?>? reportsToId,
  }) {
    return EmployeesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      branch: branch ?? this.branch,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      joinedDate: joinedDate ?? this.joinedDate,
      bio: bio ?? this.bio,
      isHrbp: isHrbp ?? this.isHrbp,
      department: department ?? this.department,
      reportsToId: reportsToId ?? this.reportsToId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (branch.present) {
      map['branch'] = Variable<String>(branch.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (joinedDate.present) {
      map['joined_date'] = Variable<DateTime>(joinedDate.value);
    }
    if (bio.present) {
      map['bio'] = Variable<String>(bio.value);
    }
    if (isHrbp.present) {
      map['is_hrbp'] = Variable<bool>(isHrbp.value);
    }
    if (department.present) {
      map['department'] = Variable<String>(department.value);
    }
    if (reportsToId.present) {
      map['reports_to_id'] = Variable<int>(reportsToId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmployeesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('role: $role, ')
          ..write('branch: $branch, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('joinedDate: $joinedDate, ')
          ..write('bio: $bio, ')
          ..write('isHrbp: $isHrbp, ')
          ..write('department: $department, ')
          ..write('reportsToId: $reportsToId')
          ..write(')'))
        .toString();
  }
}

class $MoodEntriesTableTable extends MoodEntriesTable
    with TableInfo<$MoodEntriesTableTable, MoodEntriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoodEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, value, note, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mood_entries_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoodEntriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MoodEntriesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoodEntriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MoodEntriesTableTable createAlias(String alias) {
    return $MoodEntriesTableTable(attachedDatabase, alias);
  }
}

class MoodEntriesTableData extends DataClass
    implements Insertable<MoodEntriesTableData> {
  final int id;
  final DateTime date;
  final int value;
  final String? note;
  final DateTime createdAt;
  const MoodEntriesTableData({
    required this.id,
    required this.date,
    required this.value,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['value'] = Variable<int>(value);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MoodEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return MoodEntriesTableCompanion(
      id: Value(id),
      date: Value(date),
      value: Value(value),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory MoodEntriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoodEntriesTableData(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      value: serializer.fromJson<int>(json['value']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'value': serializer.toJson<int>(value),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MoodEntriesTableData copyWith({
    int? id,
    DateTime? date,
    int? value,
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
  }) => MoodEntriesTableData(
    id: id ?? this.id,
    date: date ?? this.date,
    value: value ?? this.value,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  MoodEntriesTableData copyWithCompanion(MoodEntriesTableCompanion data) {
    return MoodEntriesTableData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      value: data.value.present ? data.value.value : this.value,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoodEntriesTableData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('value: $value, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, value, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoodEntriesTableData &&
          other.id == this.id &&
          other.date == this.date &&
          other.value == this.value &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class MoodEntriesTableCompanion extends UpdateCompanion<MoodEntriesTableData> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<int> value;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  const MoodEntriesTableCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.value = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MoodEntriesTableCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required int value,
    this.note = const Value.absent(),
    required DateTime createdAt,
  }) : date = Value(date),
       value = Value(value),
       createdAt = Value(createdAt);
  static Insertable<MoodEntriesTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<int>? value,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (value != null) 'value': value,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MoodEntriesTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<int>? value,
    Value<String?>? note,
    Value<DateTime>? createdAt,
  }) {
    return MoodEntriesTableCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      value: value ?? this.value,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoodEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('value: $value, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTableTable extends JournalEntriesTable
    with TableInfo<$JournalEntriesTableTable, JournalEntriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
    'prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, date, content, prompt, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    } else if (isInserting) {
      context.missing(_promptMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntriesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $JournalEntriesTableTable createAlias(String alias) {
    return $JournalEntriesTableTable(attachedDatabase, alias);
  }
}

class JournalEntriesTableData extends DataClass
    implements Insertable<JournalEntriesTableData> {
  final int id;
  final DateTime date;
  final String content;
  final String prompt;
  final DateTime createdAt;
  const JournalEntriesTableData({
    required this.id,
    required this.date,
    required this.content,
    required this.prompt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['content'] = Variable<String>(content);
    map['prompt'] = Variable<String>(prompt);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  JournalEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesTableCompanion(
      id: Value(id),
      date: Value(date),
      content: Value(content),
      prompt: Value(prompt),
      createdAt: Value(createdAt),
    );
  }

  factory JournalEntriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntriesTableData(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      content: serializer.fromJson<String>(json['content']),
      prompt: serializer.fromJson<String>(json['prompt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'content': serializer.toJson<String>(content),
      'prompt': serializer.toJson<String>(prompt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  JournalEntriesTableData copyWith({
    int? id,
    DateTime? date,
    String? content,
    String? prompt,
    DateTime? createdAt,
  }) => JournalEntriesTableData(
    id: id ?? this.id,
    date: date ?? this.date,
    content: content ?? this.content,
    prompt: prompt ?? this.prompt,
    createdAt: createdAt ?? this.createdAt,
  );
  JournalEntriesTableData copyWithCompanion(JournalEntriesTableCompanion data) {
    return JournalEntriesTableData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      content: data.content.present ? data.content.value : this.content,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesTableData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('content: $content, ')
          ..write('prompt: $prompt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, content, prompt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntriesTableData &&
          other.id == this.id &&
          other.date == this.date &&
          other.content == this.content &&
          other.prompt == this.prompt &&
          other.createdAt == this.createdAt);
}

class JournalEntriesTableCompanion
    extends UpdateCompanion<JournalEntriesTableData> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> content;
  final Value<String> prompt;
  final Value<DateTime> createdAt;
  const JournalEntriesTableCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.content = const Value.absent(),
    this.prompt = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  JournalEntriesTableCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String content,
    required String prompt,
    required DateTime createdAt,
  }) : date = Value(date),
       content = Value(content),
       prompt = Value(prompt),
       createdAt = Value(createdAt);
  static Insertable<JournalEntriesTableData> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? content,
    Expression<String>? prompt,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (content != null) 'content': content,
      if (prompt != null) 'prompt': prompt,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  JournalEntriesTableCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? content,
    Value<String>? prompt,
    Value<DateTime>? createdAt,
  }) {
    return JournalEntriesTableCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      content: content ?? this.content,
      prompt: prompt ?? this.prompt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('content: $content, ')
          ..write('prompt: $prompt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $MissionProgressTableTable extends MissionProgressTable
    with TableInfo<$MissionProgressTableTable, MissionProgressTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MissionProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _missionIdMeta = const VerificationMeta(
    'missionId',
  );
  @override
  late final GeneratedColumn<int> missionId = GeneratedColumn<int>(
    'mission_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currentProgressMeta = const VerificationMeta(
    'currentProgress',
  );
  @override
  late final GeneratedColumn<int> currentProgress = GeneratedColumn<int>(
    'current_progress',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    missionId,
    currentProgress,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mission_progress_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MissionProgressTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    }
    if (data.containsKey('current_progress')) {
      context.handle(
        _currentProgressMeta,
        currentProgress.isAcceptableOrUnknown(
          data['current_progress']!,
          _currentProgressMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {missionId};
  @override
  MissionProgressTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MissionProgressTableData(
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mission_id'],
      )!,
      currentProgress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_progress'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $MissionProgressTableTable createAlias(String alias) {
    return $MissionProgressTableTable(attachedDatabase, alias);
  }
}

class MissionProgressTableData extends DataClass
    implements Insertable<MissionProgressTableData> {
  final int missionId;
  final int currentProgress;
  final DateTime? completedAt;
  const MissionProgressTableData({
    required this.missionId,
    required this.currentProgress,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mission_id'] = Variable<int>(missionId);
    map['current_progress'] = Variable<int>(currentProgress);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  MissionProgressTableCompanion toCompanion(bool nullToAbsent) {
    return MissionProgressTableCompanion(
      missionId: Value(missionId),
      currentProgress: Value(currentProgress),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory MissionProgressTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MissionProgressTableData(
      missionId: serializer.fromJson<int>(json['missionId']),
      currentProgress: serializer.fromJson<int>(json['currentProgress']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'missionId': serializer.toJson<int>(missionId),
      'currentProgress': serializer.toJson<int>(currentProgress),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  MissionProgressTableData copyWith({
    int? missionId,
    int? currentProgress,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => MissionProgressTableData(
    missionId: missionId ?? this.missionId,
    currentProgress: currentProgress ?? this.currentProgress,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  MissionProgressTableData copyWithCompanion(
    MissionProgressTableCompanion data,
  ) {
    return MissionProgressTableData(
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      currentProgress: data.currentProgress.present
          ? data.currentProgress.value
          : this.currentProgress,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MissionProgressTableData(')
          ..write('missionId: $missionId, ')
          ..write('currentProgress: $currentProgress, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(missionId, currentProgress, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MissionProgressTableData &&
          other.missionId == this.missionId &&
          other.currentProgress == this.currentProgress &&
          other.completedAt == this.completedAt);
}

class MissionProgressTableCompanion
    extends UpdateCompanion<MissionProgressTableData> {
  final Value<int> missionId;
  final Value<int> currentProgress;
  final Value<DateTime?> completedAt;
  const MissionProgressTableCompanion({
    this.missionId = const Value.absent(),
    this.currentProgress = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  MissionProgressTableCompanion.insert({
    this.missionId = const Value.absent(),
    this.currentProgress = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  static Insertable<MissionProgressTableData> custom({
    Expression<int>? missionId,
    Expression<int>? currentProgress,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (missionId != null) 'mission_id': missionId,
      if (currentProgress != null) 'current_progress': currentProgress,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  MissionProgressTableCompanion copyWith({
    Value<int>? missionId,
    Value<int>? currentProgress,
    Value<DateTime?>? completedAt,
  }) {
    return MissionProgressTableCompanion(
      missionId: missionId ?? this.missionId,
      currentProgress: currentProgress ?? this.currentProgress,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (missionId.present) {
      map['mission_id'] = Variable<int>(missionId.value);
    }
    if (currentProgress.present) {
      map['current_progress'] = Variable<int>(currentProgress.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MissionProgressTableCompanion(')
          ..write('missionId: $missionId, ')
          ..write('currentProgress: $currentProgress, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $EarnedBadgesTableTable extends EarnedBadgesTable
    with TableInfo<$EarnedBadgesTableTable, EarnedBadgesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EarnedBadgesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _badgeIdMeta = const VerificationMeta(
    'badgeId',
  );
  @override
  late final GeneratedColumn<int> badgeId = GeneratedColumn<int>(
    'badge_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _earnedAtMeta = const VerificationMeta(
    'earnedAt',
  );
  @override
  late final GeneratedColumn<DateTime> earnedAt = GeneratedColumn<DateTime>(
    'earned_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [badgeId, earnedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'earned_badges_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<EarnedBadgesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('badge_id')) {
      context.handle(
        _badgeIdMeta,
        badgeId.isAcceptableOrUnknown(data['badge_id']!, _badgeIdMeta),
      );
    }
    if (data.containsKey('earned_at')) {
      context.handle(
        _earnedAtMeta,
        earnedAt.isAcceptableOrUnknown(data['earned_at']!, _earnedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_earnedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {badgeId};
  @override
  EarnedBadgesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EarnedBadgesTableData(
      badgeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}badge_id'],
      )!,
      earnedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}earned_at'],
      )!,
    );
  }

  @override
  $EarnedBadgesTableTable createAlias(String alias) {
    return $EarnedBadgesTableTable(attachedDatabase, alias);
  }
}

class EarnedBadgesTableData extends DataClass
    implements Insertable<EarnedBadgesTableData> {
  final int badgeId;
  final DateTime earnedAt;
  const EarnedBadgesTableData({required this.badgeId, required this.earnedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['badge_id'] = Variable<int>(badgeId);
    map['earned_at'] = Variable<DateTime>(earnedAt);
    return map;
  }

  EarnedBadgesTableCompanion toCompanion(bool nullToAbsent) {
    return EarnedBadgesTableCompanion(
      badgeId: Value(badgeId),
      earnedAt: Value(earnedAt),
    );
  }

  factory EarnedBadgesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EarnedBadgesTableData(
      badgeId: serializer.fromJson<int>(json['badgeId']),
      earnedAt: serializer.fromJson<DateTime>(json['earnedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'badgeId': serializer.toJson<int>(badgeId),
      'earnedAt': serializer.toJson<DateTime>(earnedAt),
    };
  }

  EarnedBadgesTableData copyWith({int? badgeId, DateTime? earnedAt}) =>
      EarnedBadgesTableData(
        badgeId: badgeId ?? this.badgeId,
        earnedAt: earnedAt ?? this.earnedAt,
      );
  EarnedBadgesTableData copyWithCompanion(EarnedBadgesTableCompanion data) {
    return EarnedBadgesTableData(
      badgeId: data.badgeId.present ? data.badgeId.value : this.badgeId,
      earnedAt: data.earnedAt.present ? data.earnedAt.value : this.earnedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EarnedBadgesTableData(')
          ..write('badgeId: $badgeId, ')
          ..write('earnedAt: $earnedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(badgeId, earnedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EarnedBadgesTableData &&
          other.badgeId == this.badgeId &&
          other.earnedAt == this.earnedAt);
}

class EarnedBadgesTableCompanion
    extends UpdateCompanion<EarnedBadgesTableData> {
  final Value<int> badgeId;
  final Value<DateTime> earnedAt;
  const EarnedBadgesTableCompanion({
    this.badgeId = const Value.absent(),
    this.earnedAt = const Value.absent(),
  });
  EarnedBadgesTableCompanion.insert({
    this.badgeId = const Value.absent(),
    required DateTime earnedAt,
  }) : earnedAt = Value(earnedAt);
  static Insertable<EarnedBadgesTableData> custom({
    Expression<int>? badgeId,
    Expression<DateTime>? earnedAt,
  }) {
    return RawValuesInsertable({
      if (badgeId != null) 'badge_id': badgeId,
      if (earnedAt != null) 'earned_at': earnedAt,
    });
  }

  EarnedBadgesTableCompanion copyWith({
    Value<int>? badgeId,
    Value<DateTime>? earnedAt,
  }) {
    return EarnedBadgesTableCompanion(
      badgeId: badgeId ?? this.badgeId,
      earnedAt: earnedAt ?? this.earnedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (badgeId.present) {
      map['badge_id'] = Variable<int>(badgeId.value);
    }
    if (earnedAt.present) {
      map['earned_at'] = Variable<DateTime>(earnedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EarnedBadgesTableCompanion(')
          ..write('badgeId: $badgeId, ')
          ..write('earnedAt: $earnedAt')
          ..write(')'))
        .toString();
  }
}

class $PointsTableTable extends PointsTable
    with TableInfo<$PointsTableTable, PointsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PointsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _totalPointsMeta = const VerificationMeta(
    'totalPoints',
  );
  @override
  late final GeneratedColumn<int> totalPoints = GeneratedColumn<int>(
    'total_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streakDaysMeta = const VerificationMeta(
    'streakDays',
  );
  @override
  late final GeneratedColumn<int> streakDays = GeneratedColumn<int>(
    'streak_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastActiveDateMeta = const VerificationMeta(
    'lastActiveDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastActiveDate =
      GeneratedColumn<DateTime>(
        'last_active_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    totalPoints,
    streakDays,
    lastActiveDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'points_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PointsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('total_points')) {
      context.handle(
        _totalPointsMeta,
        totalPoints.isAcceptableOrUnknown(
          data['total_points']!,
          _totalPointsMeta,
        ),
      );
    }
    if (data.containsKey('streak_days')) {
      context.handle(
        _streakDaysMeta,
        streakDays.isAcceptableOrUnknown(data['streak_days']!, _streakDaysMeta),
      );
    }
    if (data.containsKey('last_active_date')) {
      context.handle(
        _lastActiveDateMeta,
        lastActiveDate.isAcceptableOrUnknown(
          data['last_active_date']!,
          _lastActiveDateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PointsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PointsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      totalPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_points'],
      )!,
      streakDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}streak_days'],
      )!,
      lastActiveDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_active_date'],
      ),
    );
  }

  @override
  $PointsTableTable createAlias(String alias) {
    return $PointsTableTable(attachedDatabase, alias);
  }
}

class PointsTableData extends DataClass implements Insertable<PointsTableData> {
  final int id;
  final int totalPoints;
  final int streakDays;
  final DateTime? lastActiveDate;
  const PointsTableData({
    required this.id,
    required this.totalPoints,
    required this.streakDays,
    this.lastActiveDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['total_points'] = Variable<int>(totalPoints);
    map['streak_days'] = Variable<int>(streakDays);
    if (!nullToAbsent || lastActiveDate != null) {
      map['last_active_date'] = Variable<DateTime>(lastActiveDate);
    }
    return map;
  }

  PointsTableCompanion toCompanion(bool nullToAbsent) {
    return PointsTableCompanion(
      id: Value(id),
      totalPoints: Value(totalPoints),
      streakDays: Value(streakDays),
      lastActiveDate: lastActiveDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActiveDate),
    );
  }

  factory PointsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PointsTableData(
      id: serializer.fromJson<int>(json['id']),
      totalPoints: serializer.fromJson<int>(json['totalPoints']),
      streakDays: serializer.fromJson<int>(json['streakDays']),
      lastActiveDate: serializer.fromJson<DateTime?>(json['lastActiveDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'totalPoints': serializer.toJson<int>(totalPoints),
      'streakDays': serializer.toJson<int>(streakDays),
      'lastActiveDate': serializer.toJson<DateTime?>(lastActiveDate),
    };
  }

  PointsTableData copyWith({
    int? id,
    int? totalPoints,
    int? streakDays,
    Value<DateTime?> lastActiveDate = const Value.absent(),
  }) => PointsTableData(
    id: id ?? this.id,
    totalPoints: totalPoints ?? this.totalPoints,
    streakDays: streakDays ?? this.streakDays,
    lastActiveDate: lastActiveDate.present
        ? lastActiveDate.value
        : this.lastActiveDate,
  );
  PointsTableData copyWithCompanion(PointsTableCompanion data) {
    return PointsTableData(
      id: data.id.present ? data.id.value : this.id,
      totalPoints: data.totalPoints.present
          ? data.totalPoints.value
          : this.totalPoints,
      streakDays: data.streakDays.present
          ? data.streakDays.value
          : this.streakDays,
      lastActiveDate: data.lastActiveDate.present
          ? data.lastActiveDate.value
          : this.lastActiveDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PointsTableData(')
          ..write('id: $id, ')
          ..write('totalPoints: $totalPoints, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastActiveDate: $lastActiveDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, totalPoints, streakDays, lastActiveDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PointsTableData &&
          other.id == this.id &&
          other.totalPoints == this.totalPoints &&
          other.streakDays == this.streakDays &&
          other.lastActiveDate == this.lastActiveDate);
}

class PointsTableCompanion extends UpdateCompanion<PointsTableData> {
  final Value<int> id;
  final Value<int> totalPoints;
  final Value<int> streakDays;
  final Value<DateTime?> lastActiveDate;
  const PointsTableCompanion({
    this.id = const Value.absent(),
    this.totalPoints = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastActiveDate = const Value.absent(),
  });
  PointsTableCompanion.insert({
    this.id = const Value.absent(),
    this.totalPoints = const Value.absent(),
    this.streakDays = const Value.absent(),
    this.lastActiveDate = const Value.absent(),
  });
  static Insertable<PointsTableData> custom({
    Expression<int>? id,
    Expression<int>? totalPoints,
    Expression<int>? streakDays,
    Expression<DateTime>? lastActiveDate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (totalPoints != null) 'total_points': totalPoints,
      if (streakDays != null) 'streak_days': streakDays,
      if (lastActiveDate != null) 'last_active_date': lastActiveDate,
    });
  }

  PointsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? totalPoints,
    Value<int>? streakDays,
    Value<DateTime?>? lastActiveDate,
  }) {
    return PointsTableCompanion(
      id: id ?? this.id,
      totalPoints: totalPoints ?? this.totalPoints,
      streakDays: streakDays ?? this.streakDays,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (totalPoints.present) {
      map['total_points'] = Variable<int>(totalPoints.value);
    }
    if (streakDays.present) {
      map['streak_days'] = Variable<int>(streakDays.value);
    }
    if (lastActiveDate.present) {
      map['last_active_date'] = Variable<DateTime>(lastActiveDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PointsTableCompanion(')
          ..write('id: $id, ')
          ..write('totalPoints: $totalPoints, ')
          ..write('streakDays: $streakDays, ')
          ..write('lastActiveDate: $lastActiveDate')
          ..write(')'))
        .toString();
  }
}

class $SurveyResponsesTableTable extends SurveyResponsesTable
    with TableInfo<$SurveyResponsesTableTable, SurveyResponsesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SurveyResponsesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _surveyIdMeta = const VerificationMeta(
    'surveyId',
  );
  @override
  late final GeneratedColumn<int> surveyId = GeneratedColumn<int>(
    'survey_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _questionIdMeta = const VerificationMeta(
    'questionId',
  );
  @override
  late final GeneratedColumn<int> questionId = GeneratedColumn<int>(
    'question_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _responseValueMeta = const VerificationMeta(
    'responseValue',
  );
  @override
  late final GeneratedColumn<String> responseValue = GeneratedColumn<String>(
    'response_value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _submittedAtMeta = const VerificationMeta(
    'submittedAt',
  );
  @override
  late final GeneratedColumn<DateTime> submittedAt = GeneratedColumn<DateTime>(
    'submitted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    surveyId,
    questionId,
    responseValue,
    submittedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'survey_responses_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SurveyResponsesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('survey_id')) {
      context.handle(
        _surveyIdMeta,
        surveyId.isAcceptableOrUnknown(data['survey_id']!, _surveyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surveyIdMeta);
    }
    if (data.containsKey('question_id')) {
      context.handle(
        _questionIdMeta,
        questionId.isAcceptableOrUnknown(data['question_id']!, _questionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_questionIdMeta);
    }
    if (data.containsKey('response_value')) {
      context.handle(
        _responseValueMeta,
        responseValue.isAcceptableOrUnknown(
          data['response_value']!,
          _responseValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_responseValueMeta);
    }
    if (data.containsKey('submitted_at')) {
      context.handle(
        _submittedAtMeta,
        submittedAt.isAcceptableOrUnknown(
          data['submitted_at']!,
          _submittedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submittedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SurveyResponsesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SurveyResponsesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      surveyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}survey_id'],
      )!,
      questionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}question_id'],
      )!,
      responseValue: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}response_value'],
      )!,
      submittedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}submitted_at'],
      )!,
    );
  }

  @override
  $SurveyResponsesTableTable createAlias(String alias) {
    return $SurveyResponsesTableTable(attachedDatabase, alias);
  }
}

class SurveyResponsesTableData extends DataClass
    implements Insertable<SurveyResponsesTableData> {
  final int id;
  final int surveyId;
  final int questionId;
  final String responseValue;
  final DateTime submittedAt;
  const SurveyResponsesTableData({
    required this.id,
    required this.surveyId,
    required this.questionId,
    required this.responseValue,
    required this.submittedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['survey_id'] = Variable<int>(surveyId);
    map['question_id'] = Variable<int>(questionId);
    map['response_value'] = Variable<String>(responseValue);
    map['submitted_at'] = Variable<DateTime>(submittedAt);
    return map;
  }

  SurveyResponsesTableCompanion toCompanion(bool nullToAbsent) {
    return SurveyResponsesTableCompanion(
      id: Value(id),
      surveyId: Value(surveyId),
      questionId: Value(questionId),
      responseValue: Value(responseValue),
      submittedAt: Value(submittedAt),
    );
  }

  factory SurveyResponsesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SurveyResponsesTableData(
      id: serializer.fromJson<int>(json['id']),
      surveyId: serializer.fromJson<int>(json['surveyId']),
      questionId: serializer.fromJson<int>(json['questionId']),
      responseValue: serializer.fromJson<String>(json['responseValue']),
      submittedAt: serializer.fromJson<DateTime>(json['submittedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'surveyId': serializer.toJson<int>(surveyId),
      'questionId': serializer.toJson<int>(questionId),
      'responseValue': serializer.toJson<String>(responseValue),
      'submittedAt': serializer.toJson<DateTime>(submittedAt),
    };
  }

  SurveyResponsesTableData copyWith({
    int? id,
    int? surveyId,
    int? questionId,
    String? responseValue,
    DateTime? submittedAt,
  }) => SurveyResponsesTableData(
    id: id ?? this.id,
    surveyId: surveyId ?? this.surveyId,
    questionId: questionId ?? this.questionId,
    responseValue: responseValue ?? this.responseValue,
    submittedAt: submittedAt ?? this.submittedAt,
  );
  SurveyResponsesTableData copyWithCompanion(
    SurveyResponsesTableCompanion data,
  ) {
    return SurveyResponsesTableData(
      id: data.id.present ? data.id.value : this.id,
      surveyId: data.surveyId.present ? data.surveyId.value : this.surveyId,
      questionId: data.questionId.present
          ? data.questionId.value
          : this.questionId,
      responseValue: data.responseValue.present
          ? data.responseValue.value
          : this.responseValue,
      submittedAt: data.submittedAt.present
          ? data.submittedAt.value
          : this.submittedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SurveyResponsesTableData(')
          ..write('id: $id, ')
          ..write('surveyId: $surveyId, ')
          ..write('questionId: $questionId, ')
          ..write('responseValue: $responseValue, ')
          ..write('submittedAt: $submittedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, surveyId, questionId, responseValue, submittedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SurveyResponsesTableData &&
          other.id == this.id &&
          other.surveyId == this.surveyId &&
          other.questionId == this.questionId &&
          other.responseValue == this.responseValue &&
          other.submittedAt == this.submittedAt);
}

class SurveyResponsesTableCompanion
    extends UpdateCompanion<SurveyResponsesTableData> {
  final Value<int> id;
  final Value<int> surveyId;
  final Value<int> questionId;
  final Value<String> responseValue;
  final Value<DateTime> submittedAt;
  const SurveyResponsesTableCompanion({
    this.id = const Value.absent(),
    this.surveyId = const Value.absent(),
    this.questionId = const Value.absent(),
    this.responseValue = const Value.absent(),
    this.submittedAt = const Value.absent(),
  });
  SurveyResponsesTableCompanion.insert({
    this.id = const Value.absent(),
    required int surveyId,
    required int questionId,
    required String responseValue,
    required DateTime submittedAt,
  }) : surveyId = Value(surveyId),
       questionId = Value(questionId),
       responseValue = Value(responseValue),
       submittedAt = Value(submittedAt);
  static Insertable<SurveyResponsesTableData> custom({
    Expression<int>? id,
    Expression<int>? surveyId,
    Expression<int>? questionId,
    Expression<String>? responseValue,
    Expression<DateTime>? submittedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (surveyId != null) 'survey_id': surveyId,
      if (questionId != null) 'question_id': questionId,
      if (responseValue != null) 'response_value': responseValue,
      if (submittedAt != null) 'submitted_at': submittedAt,
    });
  }

  SurveyResponsesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? surveyId,
    Value<int>? questionId,
    Value<String>? responseValue,
    Value<DateTime>? submittedAt,
  }) {
    return SurveyResponsesTableCompanion(
      id: id ?? this.id,
      surveyId: surveyId ?? this.surveyId,
      questionId: questionId ?? this.questionId,
      responseValue: responseValue ?? this.responseValue,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (surveyId.present) {
      map['survey_id'] = Variable<int>(surveyId.value);
    }
    if (questionId.present) {
      map['question_id'] = Variable<int>(questionId.value);
    }
    if (responseValue.present) {
      map['response_value'] = Variable<String>(responseValue.value);
    }
    if (submittedAt.present) {
      map['submitted_at'] = Variable<DateTime>(submittedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SurveyResponsesTableCompanion(')
          ..write('id: $id, ')
          ..write('surveyId: $surveyId, ')
          ..write('questionId: $questionId, ')
          ..write('responseValue: $responseValue, ')
          ..write('submittedAt: $submittedAt')
          ..write(')'))
        .toString();
  }
}

class $SpeakupSubmissionsTableTable extends SpeakupSubmissionsTable
    with TableInfo<$SpeakupSubmissionsTableTable, SpeakupSubmissionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeakupSubmissionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _submittedAtMeta = const VerificationMeta(
    'submittedAt',
  );
  @override
  late final GeneratedColumn<DateTime> submittedAt = GeneratedColumn<DateTime>(
    'submitted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    reference,
    category,
    body,
    submittedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'speakup_submissions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeakupSubmissionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    } else if (isInserting) {
      context.missing(_referenceMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('submitted_at')) {
      context.handle(
        _submittedAtMeta,
        submittedAt.isAcceptableOrUnknown(
          data['submitted_at']!,
          _submittedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_submittedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeakupSubmissionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeakupSubmissionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      submittedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}submitted_at'],
      )!,
    );
  }

  @override
  $SpeakupSubmissionsTableTable createAlias(String alias) {
    return $SpeakupSubmissionsTableTable(attachedDatabase, alias);
  }
}

class SpeakupSubmissionsTableData extends DataClass
    implements Insertable<SpeakupSubmissionsTableData> {
  final int id;
  final String reference;
  final String category;
  final String body;
  final DateTime submittedAt;
  const SpeakupSubmissionsTableData({
    required this.id,
    required this.reference,
    required this.category,
    required this.body,
    required this.submittedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['reference'] = Variable<String>(reference);
    map['category'] = Variable<String>(category);
    map['body'] = Variable<String>(body);
    map['submitted_at'] = Variable<DateTime>(submittedAt);
    return map;
  }

  SpeakupSubmissionsTableCompanion toCompanion(bool nullToAbsent) {
    return SpeakupSubmissionsTableCompanion(
      id: Value(id),
      reference: Value(reference),
      category: Value(category),
      body: Value(body),
      submittedAt: Value(submittedAt),
    );
  }

  factory SpeakupSubmissionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeakupSubmissionsTableData(
      id: serializer.fromJson<int>(json['id']),
      reference: serializer.fromJson<String>(json['reference']),
      category: serializer.fromJson<String>(json['category']),
      body: serializer.fromJson<String>(json['body']),
      submittedAt: serializer.fromJson<DateTime>(json['submittedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'reference': serializer.toJson<String>(reference),
      'category': serializer.toJson<String>(category),
      'body': serializer.toJson<String>(body),
      'submittedAt': serializer.toJson<DateTime>(submittedAt),
    };
  }

  SpeakupSubmissionsTableData copyWith({
    int? id,
    String? reference,
    String? category,
    String? body,
    DateTime? submittedAt,
  }) => SpeakupSubmissionsTableData(
    id: id ?? this.id,
    reference: reference ?? this.reference,
    category: category ?? this.category,
    body: body ?? this.body,
    submittedAt: submittedAt ?? this.submittedAt,
  );
  SpeakupSubmissionsTableData copyWithCompanion(
    SpeakupSubmissionsTableCompanion data,
  ) {
    return SpeakupSubmissionsTableData(
      id: data.id.present ? data.id.value : this.id,
      reference: data.reference.present ? data.reference.value : this.reference,
      category: data.category.present ? data.category.value : this.category,
      body: data.body.present ? data.body.value : this.body,
      submittedAt: data.submittedAt.present
          ? data.submittedAt.value
          : this.submittedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeakupSubmissionsTableData(')
          ..write('id: $id, ')
          ..write('reference: $reference, ')
          ..write('category: $category, ')
          ..write('body: $body, ')
          ..write('submittedAt: $submittedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, reference, category, body, submittedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeakupSubmissionsTableData &&
          other.id == this.id &&
          other.reference == this.reference &&
          other.category == this.category &&
          other.body == this.body &&
          other.submittedAt == this.submittedAt);
}

class SpeakupSubmissionsTableCompanion
    extends UpdateCompanion<SpeakupSubmissionsTableData> {
  final Value<int> id;
  final Value<String> reference;
  final Value<String> category;
  final Value<String> body;
  final Value<DateTime> submittedAt;
  const SpeakupSubmissionsTableCompanion({
    this.id = const Value.absent(),
    this.reference = const Value.absent(),
    this.category = const Value.absent(),
    this.body = const Value.absent(),
    this.submittedAt = const Value.absent(),
  });
  SpeakupSubmissionsTableCompanion.insert({
    this.id = const Value.absent(),
    required String reference,
    required String category,
    required String body,
    required DateTime submittedAt,
  }) : reference = Value(reference),
       category = Value(category),
       body = Value(body),
       submittedAt = Value(submittedAt);
  static Insertable<SpeakupSubmissionsTableData> custom({
    Expression<int>? id,
    Expression<String>? reference,
    Expression<String>? category,
    Expression<String>? body,
    Expression<DateTime>? submittedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (reference != null) 'reference': reference,
      if (category != null) 'category': category,
      if (body != null) 'body': body,
      if (submittedAt != null) 'submitted_at': submittedAt,
    });
  }

  SpeakupSubmissionsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? reference,
    Value<String>? category,
    Value<String>? body,
    Value<DateTime>? submittedAt,
  }) {
    return SpeakupSubmissionsTableCompanion(
      id: id ?? this.id,
      reference: reference ?? this.reference,
      category: category ?? this.category,
      body: body ?? this.body,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (submittedAt.present) {
      map['submitted_at'] = Variable<DateTime>(submittedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeakupSubmissionsTableCompanion(')
          ..write('id: $id, ')
          ..write('reference: $reference, ')
          ..write('category: $category, ')
          ..write('body: $body, ')
          ..write('submittedAt: $submittedAt')
          ..write(')'))
        .toString();
  }
}

class $DailyBoostLogsTableTable extends DailyBoostLogsTable
    with TableInfo<$DailyBoostLogsTableTable, DailyBoostLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyBoostLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hydrationCupsMeta = const VerificationMeta(
    'hydrationCups',
  );
  @override
  late final GeneratedColumn<int> hydrationCups = GeneratedColumn<int>(
    'hydration_cups',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sleepHoursMeta = const VerificationMeta(
    'sleepHours',
  );
  @override
  late final GeneratedColumn<int> sleepHours = GeneratedColumn<int>(
    'sleep_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _moodLoggedMeta = const VerificationMeta(
    'moodLogged',
  );
  @override
  late final GeneratedColumn<bool> moodLogged = GeneratedColumn<bool>(
    'mood_logged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mood_logged" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    date,
    steps,
    hydrationCups,
    sleepHours,
    moodLogged,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_boost_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyBoostLogsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    if (data.containsKey('hydration_cups')) {
      context.handle(
        _hydrationCupsMeta,
        hydrationCups.isAcceptableOrUnknown(
          data['hydration_cups']!,
          _hydrationCupsMeta,
        ),
      );
    }
    if (data.containsKey('sleep_hours')) {
      context.handle(
        _sleepHoursMeta,
        sleepHours.isAcceptableOrUnknown(data['sleep_hours']!, _sleepHoursMeta),
      );
    }
    if (data.containsKey('mood_logged')) {
      context.handle(
        _moodLoggedMeta,
        moodLogged.isAcceptableOrUnknown(data['mood_logged']!, _moodLoggedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date};
  @override
  DailyBoostLogsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyBoostLogsTableData(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
      hydrationCups: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hydration_cups'],
      )!,
      sleepHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_hours'],
      )!,
      moodLogged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mood_logged'],
      )!,
    );
  }

  @override
  $DailyBoostLogsTableTable createAlias(String alias) {
    return $DailyBoostLogsTableTable(attachedDatabase, alias);
  }
}

class DailyBoostLogsTableData extends DataClass
    implements Insertable<DailyBoostLogsTableData> {
  final DateTime date;
  final int steps;
  final int hydrationCups;
  final int sleepHours;
  final bool moodLogged;
  const DailyBoostLogsTableData({
    required this.date,
    required this.steps,
    required this.hydrationCups,
    required this.sleepHours,
    required this.moodLogged,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<DateTime>(date);
    map['steps'] = Variable<int>(steps);
    map['hydration_cups'] = Variable<int>(hydrationCups);
    map['sleep_hours'] = Variable<int>(sleepHours);
    map['mood_logged'] = Variable<bool>(moodLogged);
    return map;
  }

  DailyBoostLogsTableCompanion toCompanion(bool nullToAbsent) {
    return DailyBoostLogsTableCompanion(
      date: Value(date),
      steps: Value(steps),
      hydrationCups: Value(hydrationCups),
      sleepHours: Value(sleepHours),
      moodLogged: Value(moodLogged),
    );
  }

  factory DailyBoostLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyBoostLogsTableData(
      date: serializer.fromJson<DateTime>(json['date']),
      steps: serializer.fromJson<int>(json['steps']),
      hydrationCups: serializer.fromJson<int>(json['hydrationCups']),
      sleepHours: serializer.fromJson<int>(json['sleepHours']),
      moodLogged: serializer.fromJson<bool>(json['moodLogged']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<DateTime>(date),
      'steps': serializer.toJson<int>(steps),
      'hydrationCups': serializer.toJson<int>(hydrationCups),
      'sleepHours': serializer.toJson<int>(sleepHours),
      'moodLogged': serializer.toJson<bool>(moodLogged),
    };
  }

  DailyBoostLogsTableData copyWith({
    DateTime? date,
    int? steps,
    int? hydrationCups,
    int? sleepHours,
    bool? moodLogged,
  }) => DailyBoostLogsTableData(
    date: date ?? this.date,
    steps: steps ?? this.steps,
    hydrationCups: hydrationCups ?? this.hydrationCups,
    sleepHours: sleepHours ?? this.sleepHours,
    moodLogged: moodLogged ?? this.moodLogged,
  );
  DailyBoostLogsTableData copyWithCompanion(DailyBoostLogsTableCompanion data) {
    return DailyBoostLogsTableData(
      date: data.date.present ? data.date.value : this.date,
      steps: data.steps.present ? data.steps.value : this.steps,
      hydrationCups: data.hydrationCups.present
          ? data.hydrationCups.value
          : this.hydrationCups,
      sleepHours: data.sleepHours.present
          ? data.sleepHours.value
          : this.sleepHours,
      moodLogged: data.moodLogged.present
          ? data.moodLogged.value
          : this.moodLogged,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyBoostLogsTableData(')
          ..write('date: $date, ')
          ..write('steps: $steps, ')
          ..write('hydrationCups: $hydrationCups, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('moodLogged: $moodLogged')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(date, steps, hydrationCups, sleepHours, moodLogged);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyBoostLogsTableData &&
          other.date == this.date &&
          other.steps == this.steps &&
          other.hydrationCups == this.hydrationCups &&
          other.sleepHours == this.sleepHours &&
          other.moodLogged == this.moodLogged);
}

class DailyBoostLogsTableCompanion
    extends UpdateCompanion<DailyBoostLogsTableData> {
  final Value<DateTime> date;
  final Value<int> steps;
  final Value<int> hydrationCups;
  final Value<int> sleepHours;
  final Value<bool> moodLogged;
  final Value<int> rowid;
  const DailyBoostLogsTableCompanion({
    this.date = const Value.absent(),
    this.steps = const Value.absent(),
    this.hydrationCups = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.moodLogged = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyBoostLogsTableCompanion.insert({
    required DateTime date,
    this.steps = const Value.absent(),
    this.hydrationCups = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.moodLogged = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : date = Value(date);
  static Insertable<DailyBoostLogsTableData> custom({
    Expression<DateTime>? date,
    Expression<int>? steps,
    Expression<int>? hydrationCups,
    Expression<int>? sleepHours,
    Expression<bool>? moodLogged,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (steps != null) 'steps': steps,
      if (hydrationCups != null) 'hydration_cups': hydrationCups,
      if (sleepHours != null) 'sleep_hours': sleepHours,
      if (moodLogged != null) 'mood_logged': moodLogged,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyBoostLogsTableCompanion copyWith({
    Value<DateTime>? date,
    Value<int>? steps,
    Value<int>? hydrationCups,
    Value<int>? sleepHours,
    Value<bool>? moodLogged,
    Value<int>? rowid,
  }) {
    return DailyBoostLogsTableCompanion(
      date: date ?? this.date,
      steps: steps ?? this.steps,
      hydrationCups: hydrationCups ?? this.hydrationCups,
      sleepHours: sleepHours ?? this.sleepHours,
      moodLogged: moodLogged ?? this.moodLogged,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (hydrationCups.present) {
      map['hydration_cups'] = Variable<int>(hydrationCups.value);
    }
    if (sleepHours.present) {
      map['sleep_hours'] = Variable<int>(sleepHours.value);
    }
    if (moodLogged.present) {
      map['mood_logged'] = Variable<bool>(moodLogged.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyBoostLogsTableCompanion(')
          ..write('date: $date, ')
          ..write('steps: $steps, ')
          ..write('hydrationCups: $hydrationCups, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('moodLogged: $moodLogged, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MindfulStreaksTableTable extends MindfulStreaksTable
    with TableInfo<$MindfulStreaksTableTable, MindfulStreaksTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MindfulStreaksTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [date, completed];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mindful_streaks_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MindfulStreaksTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date};
  @override
  MindfulStreaksTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MindfulStreaksTableData(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
    );
  }

  @override
  $MindfulStreaksTableTable createAlias(String alias) {
    return $MindfulStreaksTableTable(attachedDatabase, alias);
  }
}

class MindfulStreaksTableData extends DataClass
    implements Insertable<MindfulStreaksTableData> {
  final DateTime date;
  final bool completed;
  const MindfulStreaksTableData({required this.date, required this.completed});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<DateTime>(date);
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  MindfulStreaksTableCompanion toCompanion(bool nullToAbsent) {
    return MindfulStreaksTableCompanion(
      date: Value(date),
      completed: Value(completed),
    );
  }

  factory MindfulStreaksTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MindfulStreaksTableData(
      date: serializer.fromJson<DateTime>(json['date']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<DateTime>(date),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  MindfulStreaksTableData copyWith({DateTime? date, bool? completed}) =>
      MindfulStreaksTableData(
        date: date ?? this.date,
        completed: completed ?? this.completed,
      );
  MindfulStreaksTableData copyWithCompanion(MindfulStreaksTableCompanion data) {
    return MindfulStreaksTableData(
      date: data.date.present ? data.date.value : this.date,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MindfulStreaksTableData(')
          ..write('date: $date, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(date, completed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MindfulStreaksTableData &&
          other.date == this.date &&
          other.completed == this.completed);
}

class MindfulStreaksTableCompanion
    extends UpdateCompanion<MindfulStreaksTableData> {
  final Value<DateTime> date;
  final Value<bool> completed;
  final Value<int> rowid;
  const MindfulStreaksTableCompanion({
    this.date = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MindfulStreaksTableCompanion.insert({
    required DateTime date,
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : date = Value(date);
  static Insertable<MindfulStreaksTableData> custom({
    Expression<DateTime>? date,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MindfulStreaksTableCompanion copyWith({
    Value<DateTime>? date,
    Value<bool>? completed,
    Value<int>? rowid,
  }) {
    return MindfulStreaksTableCompanion(
      date: date ?? this.date,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MindfulStreaksTableCompanion(')
          ..write('date: $date, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PoliciesTableTable extends PoliciesTable
    with TableInfo<$PoliciesTableTable, PoliciesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PoliciesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _lastUpdatedMeta = const VerificationMeta(
    'lastUpdated',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
    'last_updated',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    body,
    lastUpdated,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'policies_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PoliciesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    }
    if (data.containsKey('last_updated')) {
      context.handle(
        _lastUpdatedMeta,
        lastUpdated.isAcceptableOrUnknown(
          data['last_updated']!,
          _lastUpdatedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PoliciesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PoliciesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      lastUpdated: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated'],
      )!,
    );
  }

  @override
  $PoliciesTableTable createAlias(String alias) {
    return $PoliciesTableTable(attachedDatabase, alias);
  }
}

class PoliciesTableData extends DataClass
    implements Insertable<PoliciesTableData> {
  final int id;
  final String title;
  final String category;
  final String body;
  final DateTime lastUpdated;
  const PoliciesTableData({
    required this.id,
    required this.title,
    required this.category,
    required this.body,
    required this.lastUpdated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['body'] = Variable<String>(body);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  PoliciesTableCompanion toCompanion(bool nullToAbsent) {
    return PoliciesTableCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      body: Value(body),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory PoliciesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PoliciesTableData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      body: serializer.fromJson<String>(json['body']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'body': serializer.toJson<String>(body),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  PoliciesTableData copyWith({
    int? id,
    String? title,
    String? category,
    String? body,
    DateTime? lastUpdated,
  }) => PoliciesTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category ?? this.category,
    body: body ?? this.body,
    lastUpdated: lastUpdated ?? this.lastUpdated,
  );
  PoliciesTableData copyWithCompanion(PoliciesTableCompanion data) {
    return PoliciesTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      body: data.body.present ? data.body.value : this.body,
      lastUpdated: data.lastUpdated.present
          ? data.lastUpdated.value
          : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PoliciesTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('body: $body, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, category, body, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PoliciesTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.body == this.body &&
          other.lastUpdated == this.lastUpdated);
}

class PoliciesTableCompanion extends UpdateCompanion<PoliciesTableData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> category;
  final Value<String> body;
  final Value<DateTime> lastUpdated;
  const PoliciesTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.body = const Value.absent(),
    this.lastUpdated = const Value.absent(),
  });
  PoliciesTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String category,
    this.body = const Value.absent(),
    required DateTime lastUpdated,
  }) : title = Value(title),
       category = Value(category),
       lastUpdated = Value(lastUpdated);
  static Insertable<PoliciesTableData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? body,
    Expression<DateTime>? lastUpdated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (body != null) 'body': body,
      if (lastUpdated != null) 'last_updated': lastUpdated,
    });
  }

  PoliciesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? category,
    Value<String>? body,
    Value<DateTime>? lastUpdated,
  }) {
    return PoliciesTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      body: body ?? this.body,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PoliciesTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('body: $body, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $NewslettersTableTable newslettersTable = $NewslettersTableTable(
    this,
  );
  late final $EventsTableTable eventsTable = $EventsTableTable(this);
  late final $BranchesTableTable branchesTable = $BranchesTableTable(this);
  late final $RecognitionsTableTable recognitionsTable =
      $RecognitionsTableTable(this);
  late final $ShoutOutsTableTable shoutOutsTable = $ShoutOutsTableTable(this);
  late final $EmployeesTableTable employeesTable = $EmployeesTableTable(this);
  late final $MoodEntriesTableTable moodEntriesTable = $MoodEntriesTableTable(
    this,
  );
  late final $JournalEntriesTableTable journalEntriesTable =
      $JournalEntriesTableTable(this);
  late final $MissionProgressTableTable missionProgressTable =
      $MissionProgressTableTable(this);
  late final $EarnedBadgesTableTable earnedBadgesTable =
      $EarnedBadgesTableTable(this);
  late final $PointsTableTable pointsTable = $PointsTableTable(this);
  late final $SurveyResponsesTableTable surveyResponsesTable =
      $SurveyResponsesTableTable(this);
  late final $SpeakupSubmissionsTableTable speakupSubmissionsTable =
      $SpeakupSubmissionsTableTable(this);
  late final $DailyBoostLogsTableTable dailyBoostLogsTable =
      $DailyBoostLogsTableTable(this);
  late final $MindfulStreaksTableTable mindfulStreaksTable =
      $MindfulStreaksTableTable(this);
  late final $PoliciesTableTable policiesTable = $PoliciesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    newslettersTable,
    eventsTable,
    branchesTable,
    recognitionsTable,
    shoutOutsTable,
    employeesTable,
    moodEntriesTable,
    journalEntriesTable,
    missionProgressTable,
    earnedBadgesTable,
    pointsTable,
    surveyResponsesTable,
    speakupSubmissionsTable,
    dailyBoostLogsTable,
    mindfulStreaksTable,
    policiesTable,
  ];
}

typedef $$NewslettersTableTableCreateCompanionBuilder =
    NewslettersTableCompanion Function({
      Value<int> id,
      required String title,
      required String excerpt,
      Value<String> body,
      Value<String> heroImageUrl,
      required String authorName,
      required String authorAvatarUrl,
      required DateTime publishedAt,
      required String category,
      required int readTimeMinutes,
      required int likes,
    });
typedef $$NewslettersTableTableUpdateCompanionBuilder =
    NewslettersTableCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> excerpt,
      Value<String> body,
      Value<String> heroImageUrl,
      Value<String> authorName,
      Value<String> authorAvatarUrl,
      Value<DateTime> publishedAt,
      Value<String> category,
      Value<int> readTimeMinutes,
      Value<int> likes,
    });

class $$NewslettersTableTableFilterComposer
    extends Composer<_$AppDatabase, $NewslettersTableTable> {
  $$NewslettersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get excerpt => $composableBuilder(
    column: $table.excerpt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorAvatarUrl => $composableBuilder(
    column: $table.authorAvatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get readTimeMinutes => $composableBuilder(
    column: $table.readTimeMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get likes => $composableBuilder(
    column: $table.likes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NewslettersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $NewslettersTableTable> {
  $$NewslettersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get excerpt => $composableBuilder(
    column: $table.excerpt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorAvatarUrl => $composableBuilder(
    column: $table.authorAvatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get readTimeMinutes => $composableBuilder(
    column: $table.readTimeMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get likes => $composableBuilder(
    column: $table.likes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NewslettersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $NewslettersTableTable> {
  $$NewslettersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get excerpt =>
      $composableBuilder(column: $table.excerpt, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authorName => $composableBuilder(
    column: $table.authorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get authorAvatarUrl => $composableBuilder(
    column: $table.authorAvatarUrl,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get readTimeMinutes => $composableBuilder(
    column: $table.readTimeMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get likes =>
      $composableBuilder(column: $table.likes, builder: (column) => column);
}

class $$NewslettersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NewslettersTableTable,
          NewslettersTableData,
          $$NewslettersTableTableFilterComposer,
          $$NewslettersTableTableOrderingComposer,
          $$NewslettersTableTableAnnotationComposer,
          $$NewslettersTableTableCreateCompanionBuilder,
          $$NewslettersTableTableUpdateCompanionBuilder,
          (
            NewslettersTableData,
            BaseReferences<
              _$AppDatabase,
              $NewslettersTableTable,
              NewslettersTableData
            >,
          ),
          NewslettersTableData,
          PrefetchHooks Function()
        > {
  $$NewslettersTableTableTableManager(
    _$AppDatabase db,
    $NewslettersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NewslettersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NewslettersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NewslettersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> excerpt = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> heroImageUrl = const Value.absent(),
                Value<String> authorName = const Value.absent(),
                Value<String> authorAvatarUrl = const Value.absent(),
                Value<DateTime> publishedAt = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> readTimeMinutes = const Value.absent(),
                Value<int> likes = const Value.absent(),
              }) => NewslettersTableCompanion(
                id: id,
                title: title,
                excerpt: excerpt,
                body: body,
                heroImageUrl: heroImageUrl,
                authorName: authorName,
                authorAvatarUrl: authorAvatarUrl,
                publishedAt: publishedAt,
                category: category,
                readTimeMinutes: readTimeMinutes,
                likes: likes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String excerpt,
                Value<String> body = const Value.absent(),
                Value<String> heroImageUrl = const Value.absent(),
                required String authorName,
                required String authorAvatarUrl,
                required DateTime publishedAt,
                required String category,
                required int readTimeMinutes,
                required int likes,
              }) => NewslettersTableCompanion.insert(
                id: id,
                title: title,
                excerpt: excerpt,
                body: body,
                heroImageUrl: heroImageUrl,
                authorName: authorName,
                authorAvatarUrl: authorAvatarUrl,
                publishedAt: publishedAt,
                category: category,
                readTimeMinutes: readTimeMinutes,
                likes: likes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NewslettersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NewslettersTableTable,
      NewslettersTableData,
      $$NewslettersTableTableFilterComposer,
      $$NewslettersTableTableOrderingComposer,
      $$NewslettersTableTableAnnotationComposer,
      $$NewslettersTableTableCreateCompanionBuilder,
      $$NewslettersTableTableUpdateCompanionBuilder,
      (
        NewslettersTableData,
        BaseReferences<
          _$AppDatabase,
          $NewslettersTableTable,
          NewslettersTableData
        >,
      ),
      NewslettersTableData,
      PrefetchHooks Function()
    >;
typedef $$EventsTableTableCreateCompanionBuilder =
    EventsTableCompanion Function({
      Value<int> id,
      required String title,
      Value<String> description,
      required String location,
      required DateTime startsAt,
      required DateTime endsAt,
      Value<String> heroImageUrl,
      required int attendeesCount,
      required int capacity,
      required String category,
      Value<bool> isRsvpd,
    });
typedef $$EventsTableTableUpdateCompanionBuilder =
    EventsTableCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> description,
      Value<String> location,
      Value<DateTime> startsAt,
      Value<DateTime> endsAt,
      Value<String> heroImageUrl,
      Value<int> attendeesCount,
      Value<int> capacity,
      Value<String> category,
      Value<bool> isRsvpd,
    });

class $$EventsTableTableFilterComposer
    extends Composer<_$AppDatabase, $EventsTableTable> {
  $$EventsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attendeesCount => $composableBuilder(
    column: $table.attendeesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRsvpd => $composableBuilder(
    column: $table.isRsvpd,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EventsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EventsTableTable> {
  $$EventsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startsAt => $composableBuilder(
    column: $table.startsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endsAt => $composableBuilder(
    column: $table.endsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attendeesCount => $composableBuilder(
    column: $table.attendeesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get capacity => $composableBuilder(
    column: $table.capacity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRsvpd => $composableBuilder(
    column: $table.isRsvpd,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EventsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EventsTableTable> {
  $$EventsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<DateTime> get startsAt =>
      $composableBuilder(column: $table.startsAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endsAt =>
      $composableBuilder(column: $table.endsAt, builder: (column) => column);

  GeneratedColumn<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attendeesCount => $composableBuilder(
    column: $table.attendeesCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get capacity =>
      $composableBuilder(column: $table.capacity, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<bool> get isRsvpd =>
      $composableBuilder(column: $table.isRsvpd, builder: (column) => column);
}

class $$EventsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EventsTableTable,
          EventsTableData,
          $$EventsTableTableFilterComposer,
          $$EventsTableTableOrderingComposer,
          $$EventsTableTableAnnotationComposer,
          $$EventsTableTableCreateCompanionBuilder,
          $$EventsTableTableUpdateCompanionBuilder,
          (
            EventsTableData,
            BaseReferences<_$AppDatabase, $EventsTableTable, EventsTableData>,
          ),
          EventsTableData,
          PrefetchHooks Function()
        > {
  $$EventsTableTableTableManager(_$AppDatabase db, $EventsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EventsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EventsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EventsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<DateTime> startsAt = const Value.absent(),
                Value<DateTime> endsAt = const Value.absent(),
                Value<String> heroImageUrl = const Value.absent(),
                Value<int> attendeesCount = const Value.absent(),
                Value<int> capacity = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<bool> isRsvpd = const Value.absent(),
              }) => EventsTableCompanion(
                id: id,
                title: title,
                description: description,
                location: location,
                startsAt: startsAt,
                endsAt: endsAt,
                heroImageUrl: heroImageUrl,
                attendeesCount: attendeesCount,
                capacity: capacity,
                category: category,
                isRsvpd: isRsvpd,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                Value<String> description = const Value.absent(),
                required String location,
                required DateTime startsAt,
                required DateTime endsAt,
                Value<String> heroImageUrl = const Value.absent(),
                required int attendeesCount,
                required int capacity,
                required String category,
                Value<bool> isRsvpd = const Value.absent(),
              }) => EventsTableCompanion.insert(
                id: id,
                title: title,
                description: description,
                location: location,
                startsAt: startsAt,
                endsAt: endsAt,
                heroImageUrl: heroImageUrl,
                attendeesCount: attendeesCount,
                capacity: capacity,
                category: category,
                isRsvpd: isRsvpd,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EventsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EventsTableTable,
      EventsTableData,
      $$EventsTableTableFilterComposer,
      $$EventsTableTableOrderingComposer,
      $$EventsTableTableAnnotationComposer,
      $$EventsTableTableCreateCompanionBuilder,
      $$EventsTableTableUpdateCompanionBuilder,
      (
        EventsTableData,
        BaseReferences<_$AppDatabase, $EventsTableTable, EventsTableData>,
      ),
      EventsTableData,
      PrefetchHooks Function()
    >;
typedef $$BranchesTableTableCreateCompanionBuilder =
    BranchesTableCompanion Function({
      Value<int> id,
      required String name,
      required String region,
      required String manager,
      required int employeeCount,
      required int performanceScore,
      required String trendDirection,
      Value<String> heroImageUrl,
    });
typedef $$BranchesTableTableUpdateCompanionBuilder =
    BranchesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> region,
      Value<String> manager,
      Value<int> employeeCount,
      Value<int> performanceScore,
      Value<String> trendDirection,
      Value<String> heroImageUrl,
    });

class $$BranchesTableTableFilterComposer
    extends Composer<_$AppDatabase, $BranchesTableTable> {
  $$BranchesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manager => $composableBuilder(
    column: $table.manager,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get employeeCount => $composableBuilder(
    column: $table.employeeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get performanceScore => $composableBuilder(
    column: $table.performanceScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trendDirection => $composableBuilder(
    column: $table.trendDirection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BranchesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BranchesTableTable> {
  $$BranchesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get region => $composableBuilder(
    column: $table.region,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manager => $composableBuilder(
    column: $table.manager,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get employeeCount => $composableBuilder(
    column: $table.employeeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get performanceScore => $composableBuilder(
    column: $table.performanceScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trendDirection => $composableBuilder(
    column: $table.trendDirection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BranchesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BranchesTableTable> {
  $$BranchesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get region =>
      $composableBuilder(column: $table.region, builder: (column) => column);

  GeneratedColumn<String> get manager =>
      $composableBuilder(column: $table.manager, builder: (column) => column);

  GeneratedColumn<int> get employeeCount => $composableBuilder(
    column: $table.employeeCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get performanceScore => $composableBuilder(
    column: $table.performanceScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trendDirection => $composableBuilder(
    column: $table.trendDirection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get heroImageUrl => $composableBuilder(
    column: $table.heroImageUrl,
    builder: (column) => column,
  );
}

class $$BranchesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BranchesTableTable,
          BranchesTableData,
          $$BranchesTableTableFilterComposer,
          $$BranchesTableTableOrderingComposer,
          $$BranchesTableTableAnnotationComposer,
          $$BranchesTableTableCreateCompanionBuilder,
          $$BranchesTableTableUpdateCompanionBuilder,
          (
            BranchesTableData,
            BaseReferences<
              _$AppDatabase,
              $BranchesTableTable,
              BranchesTableData
            >,
          ),
          BranchesTableData,
          PrefetchHooks Function()
        > {
  $$BranchesTableTableTableManager(_$AppDatabase db, $BranchesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BranchesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BranchesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BranchesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> region = const Value.absent(),
                Value<String> manager = const Value.absent(),
                Value<int> employeeCount = const Value.absent(),
                Value<int> performanceScore = const Value.absent(),
                Value<String> trendDirection = const Value.absent(),
                Value<String> heroImageUrl = const Value.absent(),
              }) => BranchesTableCompanion(
                id: id,
                name: name,
                region: region,
                manager: manager,
                employeeCount: employeeCount,
                performanceScore: performanceScore,
                trendDirection: trendDirection,
                heroImageUrl: heroImageUrl,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String region,
                required String manager,
                required int employeeCount,
                required int performanceScore,
                required String trendDirection,
                Value<String> heroImageUrl = const Value.absent(),
              }) => BranchesTableCompanion.insert(
                id: id,
                name: name,
                region: region,
                manager: manager,
                employeeCount: employeeCount,
                performanceScore: performanceScore,
                trendDirection: trendDirection,
                heroImageUrl: heroImageUrl,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BranchesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BranchesTableTable,
      BranchesTableData,
      $$BranchesTableTableFilterComposer,
      $$BranchesTableTableOrderingComposer,
      $$BranchesTableTableAnnotationComposer,
      $$BranchesTableTableCreateCompanionBuilder,
      $$BranchesTableTableUpdateCompanionBuilder,
      (
        BranchesTableData,
        BaseReferences<_$AppDatabase, $BranchesTableTable, BranchesTableData>,
      ),
      BranchesTableData,
      PrefetchHooks Function()
    >;
typedef $$RecognitionsTableTableCreateCompanionBuilder =
    RecognitionsTableCompanion Function({
      Value<int> id,
      required String employeeName,
      required String role,
      required String branch,
      required String photoUrl,
      required int monthlyPoints,
      required String achievement,
    });
typedef $$RecognitionsTableTableUpdateCompanionBuilder =
    RecognitionsTableCompanion Function({
      Value<int> id,
      Value<String> employeeName,
      Value<String> role,
      Value<String> branch,
      Value<String> photoUrl,
      Value<int> monthlyPoints,
      Value<String> achievement,
    });

class $$RecognitionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecognitionsTableTable> {
  $$RecognitionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeName => $composableBuilder(
    column: $table.employeeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthlyPoints => $composableBuilder(
    column: $table.monthlyPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get achievement => $composableBuilder(
    column: $table.achievement,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecognitionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecognitionsTableTable> {
  $$RecognitionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeName => $composableBuilder(
    column: $table.employeeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthlyPoints => $composableBuilder(
    column: $table.monthlyPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get achievement => $composableBuilder(
    column: $table.achievement,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecognitionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecognitionsTableTable> {
  $$RecognitionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get employeeName => $composableBuilder(
    column: $table.employeeName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get photoUrl =>
      $composableBuilder(column: $table.photoUrl, builder: (column) => column);

  GeneratedColumn<int> get monthlyPoints => $composableBuilder(
    column: $table.monthlyPoints,
    builder: (column) => column,
  );

  GeneratedColumn<String> get achievement => $composableBuilder(
    column: $table.achievement,
    builder: (column) => column,
  );
}

class $$RecognitionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecognitionsTableTable,
          RecognitionsTableData,
          $$RecognitionsTableTableFilterComposer,
          $$RecognitionsTableTableOrderingComposer,
          $$RecognitionsTableTableAnnotationComposer,
          $$RecognitionsTableTableCreateCompanionBuilder,
          $$RecognitionsTableTableUpdateCompanionBuilder,
          (
            RecognitionsTableData,
            BaseReferences<
              _$AppDatabase,
              $RecognitionsTableTable,
              RecognitionsTableData
            >,
          ),
          RecognitionsTableData,
          PrefetchHooks Function()
        > {
  $$RecognitionsTableTableTableManager(
    _$AppDatabase db,
    $RecognitionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecognitionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecognitionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecognitionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> employeeName = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> branch = const Value.absent(),
                Value<String> photoUrl = const Value.absent(),
                Value<int> monthlyPoints = const Value.absent(),
                Value<String> achievement = const Value.absent(),
              }) => RecognitionsTableCompanion(
                id: id,
                employeeName: employeeName,
                role: role,
                branch: branch,
                photoUrl: photoUrl,
                monthlyPoints: monthlyPoints,
                achievement: achievement,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String employeeName,
                required String role,
                required String branch,
                required String photoUrl,
                required int monthlyPoints,
                required String achievement,
              }) => RecognitionsTableCompanion.insert(
                id: id,
                employeeName: employeeName,
                role: role,
                branch: branch,
                photoUrl: photoUrl,
                monthlyPoints: monthlyPoints,
                achievement: achievement,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecognitionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecognitionsTableTable,
      RecognitionsTableData,
      $$RecognitionsTableTableFilterComposer,
      $$RecognitionsTableTableOrderingComposer,
      $$RecognitionsTableTableAnnotationComposer,
      $$RecognitionsTableTableCreateCompanionBuilder,
      $$RecognitionsTableTableUpdateCompanionBuilder,
      (
        RecognitionsTableData,
        BaseReferences<
          _$AppDatabase,
          $RecognitionsTableTable,
          RecognitionsTableData
        >,
      ),
      RecognitionsTableData,
      PrefetchHooks Function()
    >;
typedef $$ShoutOutsTableTableCreateCompanionBuilder =
    ShoutOutsTableCompanion Function({
      Value<int> id,
      required String fromName,
      required int toEmployeeId,
      required String toName,
      required String message,
      required DateTime sentAt,
    });
typedef $$ShoutOutsTableTableUpdateCompanionBuilder =
    ShoutOutsTableCompanion Function({
      Value<int> id,
      Value<String> fromName,
      Value<int> toEmployeeId,
      Value<String> toName,
      Value<String> message,
      Value<DateTime> sentAt,
    });

class $$ShoutOutsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ShoutOutsTableTable> {
  $$ShoutOutsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get toEmployeeId => $composableBuilder(
    column: $table.toEmployeeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get toName => $composableBuilder(
    column: $table.toName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShoutOutsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ShoutOutsTableTable> {
  $$ShoutOutsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fromName => $composableBuilder(
    column: $table.fromName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get toEmployeeId => $composableBuilder(
    column: $table.toEmployeeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get toName => $composableBuilder(
    column: $table.toName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sentAt => $composableBuilder(
    column: $table.sentAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShoutOutsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShoutOutsTableTable> {
  $$ShoutOutsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fromName =>
      $composableBuilder(column: $table.fromName, builder: (column) => column);

  GeneratedColumn<int> get toEmployeeId => $composableBuilder(
    column: $table.toEmployeeId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get toName =>
      $composableBuilder(column: $table.toName, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<DateTime> get sentAt =>
      $composableBuilder(column: $table.sentAt, builder: (column) => column);
}

class $$ShoutOutsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShoutOutsTableTable,
          ShoutOutsTableData,
          $$ShoutOutsTableTableFilterComposer,
          $$ShoutOutsTableTableOrderingComposer,
          $$ShoutOutsTableTableAnnotationComposer,
          $$ShoutOutsTableTableCreateCompanionBuilder,
          $$ShoutOutsTableTableUpdateCompanionBuilder,
          (
            ShoutOutsTableData,
            BaseReferences<
              _$AppDatabase,
              $ShoutOutsTableTable,
              ShoutOutsTableData
            >,
          ),
          ShoutOutsTableData,
          PrefetchHooks Function()
        > {
  $$ShoutOutsTableTableTableManager(
    _$AppDatabase db,
    $ShoutOutsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShoutOutsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShoutOutsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShoutOutsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fromName = const Value.absent(),
                Value<int> toEmployeeId = const Value.absent(),
                Value<String> toName = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<DateTime> sentAt = const Value.absent(),
              }) => ShoutOutsTableCompanion(
                id: id,
                fromName: fromName,
                toEmployeeId: toEmployeeId,
                toName: toName,
                message: message,
                sentAt: sentAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fromName,
                required int toEmployeeId,
                required String toName,
                required String message,
                required DateTime sentAt,
              }) => ShoutOutsTableCompanion.insert(
                id: id,
                fromName: fromName,
                toEmployeeId: toEmployeeId,
                toName: toName,
                message: message,
                sentAt: sentAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShoutOutsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShoutOutsTableTable,
      ShoutOutsTableData,
      $$ShoutOutsTableTableFilterComposer,
      $$ShoutOutsTableTableOrderingComposer,
      $$ShoutOutsTableTableAnnotationComposer,
      $$ShoutOutsTableTableCreateCompanionBuilder,
      $$ShoutOutsTableTableUpdateCompanionBuilder,
      (
        ShoutOutsTableData,
        BaseReferences<_$AppDatabase, $ShoutOutsTableTable, ShoutOutsTableData>,
      ),
      ShoutOutsTableData,
      PrefetchHooks Function()
    >;
typedef $$EmployeesTableTableCreateCompanionBuilder =
    EmployeesTableCompanion Function({
      Value<int> id,
      required String name,
      required String role,
      required String branch,
      required String avatarUrl,
      required String email,
      required String phone,
      required DateTime joinedDate,
      Value<String> bio,
      Value<bool> isHrbp,
      required String department,
      Value<int?> reportsToId,
    });
typedef $$EmployeesTableTableUpdateCompanionBuilder =
    EmployeesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> role,
      Value<String> branch,
      Value<String> avatarUrl,
      Value<String> email,
      Value<String> phone,
      Value<DateTime> joinedDate,
      Value<String> bio,
      Value<bool> isHrbp,
      Value<String> department,
      Value<int?> reportsToId,
    });

class $$EmployeesTableTableFilterComposer
    extends Composer<_$AppDatabase, $EmployeesTableTable> {
  $$EmployeesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get joinedDate => $composableBuilder(
    column: $table.joinedDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHrbp => $composableBuilder(
    column: $table.isHrbp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get department => $composableBuilder(
    column: $table.department,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reportsToId => $composableBuilder(
    column: $table.reportsToId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EmployeesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EmployeesTableTable> {
  $$EmployeesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get branch => $composableBuilder(
    column: $table.branch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get joinedDate => $composableBuilder(
    column: $table.joinedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bio => $composableBuilder(
    column: $table.bio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHrbp => $composableBuilder(
    column: $table.isHrbp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get department => $composableBuilder(
    column: $table.department,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reportsToId => $composableBuilder(
    column: $table.reportsToId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmployeesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmployeesTableTable> {
  $$EmployeesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get branch =>
      $composableBuilder(column: $table.branch, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<DateTime> get joinedDate => $composableBuilder(
    column: $table.joinedDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bio =>
      $composableBuilder(column: $table.bio, builder: (column) => column);

  GeneratedColumn<bool> get isHrbp =>
      $composableBuilder(column: $table.isHrbp, builder: (column) => column);

  GeneratedColumn<String> get department => $composableBuilder(
    column: $table.department,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reportsToId => $composableBuilder(
    column: $table.reportsToId,
    builder: (column) => column,
  );
}

class $$EmployeesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmployeesTableTable,
          EmployeesTableData,
          $$EmployeesTableTableFilterComposer,
          $$EmployeesTableTableOrderingComposer,
          $$EmployeesTableTableAnnotationComposer,
          $$EmployeesTableTableCreateCompanionBuilder,
          $$EmployeesTableTableUpdateCompanionBuilder,
          (
            EmployeesTableData,
            BaseReferences<
              _$AppDatabase,
              $EmployeesTableTable,
              EmployeesTableData
            >,
          ),
          EmployeesTableData,
          PrefetchHooks Function()
        > {
  $$EmployeesTableTableTableManager(
    _$AppDatabase db,
    $EmployeesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmployeesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmployeesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmployeesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> branch = const Value.absent(),
                Value<String> avatarUrl = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<DateTime> joinedDate = const Value.absent(),
                Value<String> bio = const Value.absent(),
                Value<bool> isHrbp = const Value.absent(),
                Value<String> department = const Value.absent(),
                Value<int?> reportsToId = const Value.absent(),
              }) => EmployeesTableCompanion(
                id: id,
                name: name,
                role: role,
                branch: branch,
                avatarUrl: avatarUrl,
                email: email,
                phone: phone,
                joinedDate: joinedDate,
                bio: bio,
                isHrbp: isHrbp,
                department: department,
                reportsToId: reportsToId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String role,
                required String branch,
                required String avatarUrl,
                required String email,
                required String phone,
                required DateTime joinedDate,
                Value<String> bio = const Value.absent(),
                Value<bool> isHrbp = const Value.absent(),
                required String department,
                Value<int?> reportsToId = const Value.absent(),
              }) => EmployeesTableCompanion.insert(
                id: id,
                name: name,
                role: role,
                branch: branch,
                avatarUrl: avatarUrl,
                email: email,
                phone: phone,
                joinedDate: joinedDate,
                bio: bio,
                isHrbp: isHrbp,
                department: department,
                reportsToId: reportsToId,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmployeesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmployeesTableTable,
      EmployeesTableData,
      $$EmployeesTableTableFilterComposer,
      $$EmployeesTableTableOrderingComposer,
      $$EmployeesTableTableAnnotationComposer,
      $$EmployeesTableTableCreateCompanionBuilder,
      $$EmployeesTableTableUpdateCompanionBuilder,
      (
        EmployeesTableData,
        BaseReferences<_$AppDatabase, $EmployeesTableTable, EmployeesTableData>,
      ),
      EmployeesTableData,
      PrefetchHooks Function()
    >;
typedef $$MoodEntriesTableTableCreateCompanionBuilder =
    MoodEntriesTableCompanion Function({
      Value<int> id,
      required DateTime date,
      required int value,
      Value<String?> note,
      required DateTime createdAt,
    });
typedef $$MoodEntriesTableTableUpdateCompanionBuilder =
    MoodEntriesTableCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<int> value,
      Value<String?> note,
      Value<DateTime> createdAt,
    });

class $$MoodEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MoodEntriesTableTable> {
  $$MoodEntriesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MoodEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MoodEntriesTableTable> {
  $$MoodEntriesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoodEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoodEntriesTableTable> {
  $$MoodEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$MoodEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoodEntriesTableTable,
          MoodEntriesTableData,
          $$MoodEntriesTableTableFilterComposer,
          $$MoodEntriesTableTableOrderingComposer,
          $$MoodEntriesTableTableAnnotationComposer,
          $$MoodEntriesTableTableCreateCompanionBuilder,
          $$MoodEntriesTableTableUpdateCompanionBuilder,
          (
            MoodEntriesTableData,
            BaseReferences<
              _$AppDatabase,
              $MoodEntriesTableTable,
              MoodEntriesTableData
            >,
          ),
          MoodEntriesTableData,
          PrefetchHooks Function()
        > {
  $$MoodEntriesTableTableTableManager(
    _$AppDatabase db,
    $MoodEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoodEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoodEntriesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoodEntriesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> value = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MoodEntriesTableCompanion(
                id: id,
                date: date,
                value: value,
                note: note,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required int value,
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
              }) => MoodEntriesTableCompanion.insert(
                id: id,
                date: date,
                value: value,
                note: note,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MoodEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoodEntriesTableTable,
      MoodEntriesTableData,
      $$MoodEntriesTableTableFilterComposer,
      $$MoodEntriesTableTableOrderingComposer,
      $$MoodEntriesTableTableAnnotationComposer,
      $$MoodEntriesTableTableCreateCompanionBuilder,
      $$MoodEntriesTableTableUpdateCompanionBuilder,
      (
        MoodEntriesTableData,
        BaseReferences<
          _$AppDatabase,
          $MoodEntriesTableTable,
          MoodEntriesTableData
        >,
      ),
      MoodEntriesTableData,
      PrefetchHooks Function()
    >;
typedef $$JournalEntriesTableTableCreateCompanionBuilder =
    JournalEntriesTableCompanion Function({
      Value<int> id,
      required DateTime date,
      required String content,
      required String prompt,
      required DateTime createdAt,
    });
typedef $$JournalEntriesTableTableUpdateCompanionBuilder =
    JournalEntriesTableCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> content,
      Value<String> prompt,
      Value<DateTime> createdAt,
    });

class $$JournalEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTableTable> {
  $$JournalEntriesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTableTable> {
  $$JournalEntriesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTableTable> {
  $$JournalEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$JournalEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTableTable,
          JournalEntriesTableData,
          $$JournalEntriesTableTableFilterComposer,
          $$JournalEntriesTableTableOrderingComposer,
          $$JournalEntriesTableTableAnnotationComposer,
          $$JournalEntriesTableTableCreateCompanionBuilder,
          $$JournalEntriesTableTableUpdateCompanionBuilder,
          (
            JournalEntriesTableData,
            BaseReferences<
              _$AppDatabase,
              $JournalEntriesTableTable,
              JournalEntriesTableData
            >,
          ),
          JournalEntriesTableData,
          PrefetchHooks Function()
        > {
  $$JournalEntriesTableTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => JournalEntriesTableCompanion(
                id: id,
                date: date,
                content: content,
                prompt: prompt,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required String content,
                required String prompt,
                required DateTime createdAt,
              }) => JournalEntriesTableCompanion.insert(
                id: id,
                date: date,
                content: content,
                prompt: prompt,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTableTable,
      JournalEntriesTableData,
      $$JournalEntriesTableTableFilterComposer,
      $$JournalEntriesTableTableOrderingComposer,
      $$JournalEntriesTableTableAnnotationComposer,
      $$JournalEntriesTableTableCreateCompanionBuilder,
      $$JournalEntriesTableTableUpdateCompanionBuilder,
      (
        JournalEntriesTableData,
        BaseReferences<
          _$AppDatabase,
          $JournalEntriesTableTable,
          JournalEntriesTableData
        >,
      ),
      JournalEntriesTableData,
      PrefetchHooks Function()
    >;
typedef $$MissionProgressTableTableCreateCompanionBuilder =
    MissionProgressTableCompanion Function({
      Value<int> missionId,
      Value<int> currentProgress,
      Value<DateTime?> completedAt,
    });
typedef $$MissionProgressTableTableUpdateCompanionBuilder =
    MissionProgressTableCompanion Function({
      Value<int> missionId,
      Value<int> currentProgress,
      Value<DateTime?> completedAt,
    });

class $$MissionProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $MissionProgressTableTable> {
  $$MissionProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get missionId => $composableBuilder(
    column: $table.missionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentProgress => $composableBuilder(
    column: $table.currentProgress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MissionProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MissionProgressTableTable> {
  $$MissionProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get missionId => $composableBuilder(
    column: $table.missionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentProgress => $composableBuilder(
    column: $table.currentProgress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MissionProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MissionProgressTableTable> {
  $$MissionProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get missionId =>
      $composableBuilder(column: $table.missionId, builder: (column) => column);

  GeneratedColumn<int> get currentProgress => $composableBuilder(
    column: $table.currentProgress,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$MissionProgressTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MissionProgressTableTable,
          MissionProgressTableData,
          $$MissionProgressTableTableFilterComposer,
          $$MissionProgressTableTableOrderingComposer,
          $$MissionProgressTableTableAnnotationComposer,
          $$MissionProgressTableTableCreateCompanionBuilder,
          $$MissionProgressTableTableUpdateCompanionBuilder,
          (
            MissionProgressTableData,
            BaseReferences<
              _$AppDatabase,
              $MissionProgressTableTable,
              MissionProgressTableData
            >,
          ),
          MissionProgressTableData,
          PrefetchHooks Function()
        > {
  $$MissionProgressTableTableTableManager(
    _$AppDatabase db,
    $MissionProgressTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MissionProgressTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MissionProgressTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MissionProgressTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> missionId = const Value.absent(),
                Value<int> currentProgress = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => MissionProgressTableCompanion(
                missionId: missionId,
                currentProgress: currentProgress,
                completedAt: completedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> missionId = const Value.absent(),
                Value<int> currentProgress = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
              }) => MissionProgressTableCompanion.insert(
                missionId: missionId,
                currentProgress: currentProgress,
                completedAt: completedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MissionProgressTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MissionProgressTableTable,
      MissionProgressTableData,
      $$MissionProgressTableTableFilterComposer,
      $$MissionProgressTableTableOrderingComposer,
      $$MissionProgressTableTableAnnotationComposer,
      $$MissionProgressTableTableCreateCompanionBuilder,
      $$MissionProgressTableTableUpdateCompanionBuilder,
      (
        MissionProgressTableData,
        BaseReferences<
          _$AppDatabase,
          $MissionProgressTableTable,
          MissionProgressTableData
        >,
      ),
      MissionProgressTableData,
      PrefetchHooks Function()
    >;
typedef $$EarnedBadgesTableTableCreateCompanionBuilder =
    EarnedBadgesTableCompanion Function({
      Value<int> badgeId,
      required DateTime earnedAt,
    });
typedef $$EarnedBadgesTableTableUpdateCompanionBuilder =
    EarnedBadgesTableCompanion Function({
      Value<int> badgeId,
      Value<DateTime> earnedAt,
    });

class $$EarnedBadgesTableTableFilterComposer
    extends Composer<_$AppDatabase, $EarnedBadgesTableTable> {
  $$EarnedBadgesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get badgeId => $composableBuilder(
    column: $table.badgeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get earnedAt => $composableBuilder(
    column: $table.earnedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EarnedBadgesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EarnedBadgesTableTable> {
  $$EarnedBadgesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get badgeId => $composableBuilder(
    column: $table.badgeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get earnedAt => $composableBuilder(
    column: $table.earnedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EarnedBadgesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EarnedBadgesTableTable> {
  $$EarnedBadgesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get badgeId =>
      $composableBuilder(column: $table.badgeId, builder: (column) => column);

  GeneratedColumn<DateTime> get earnedAt =>
      $composableBuilder(column: $table.earnedAt, builder: (column) => column);
}

class $$EarnedBadgesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EarnedBadgesTableTable,
          EarnedBadgesTableData,
          $$EarnedBadgesTableTableFilterComposer,
          $$EarnedBadgesTableTableOrderingComposer,
          $$EarnedBadgesTableTableAnnotationComposer,
          $$EarnedBadgesTableTableCreateCompanionBuilder,
          $$EarnedBadgesTableTableUpdateCompanionBuilder,
          (
            EarnedBadgesTableData,
            BaseReferences<
              _$AppDatabase,
              $EarnedBadgesTableTable,
              EarnedBadgesTableData
            >,
          ),
          EarnedBadgesTableData,
          PrefetchHooks Function()
        > {
  $$EarnedBadgesTableTableTableManager(
    _$AppDatabase db,
    $EarnedBadgesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EarnedBadgesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EarnedBadgesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EarnedBadgesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> badgeId = const Value.absent(),
                Value<DateTime> earnedAt = const Value.absent(),
              }) => EarnedBadgesTableCompanion(
                badgeId: badgeId,
                earnedAt: earnedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> badgeId = const Value.absent(),
                required DateTime earnedAt,
              }) => EarnedBadgesTableCompanion.insert(
                badgeId: badgeId,
                earnedAt: earnedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EarnedBadgesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EarnedBadgesTableTable,
      EarnedBadgesTableData,
      $$EarnedBadgesTableTableFilterComposer,
      $$EarnedBadgesTableTableOrderingComposer,
      $$EarnedBadgesTableTableAnnotationComposer,
      $$EarnedBadgesTableTableCreateCompanionBuilder,
      $$EarnedBadgesTableTableUpdateCompanionBuilder,
      (
        EarnedBadgesTableData,
        BaseReferences<
          _$AppDatabase,
          $EarnedBadgesTableTable,
          EarnedBadgesTableData
        >,
      ),
      EarnedBadgesTableData,
      PrefetchHooks Function()
    >;
typedef $$PointsTableTableCreateCompanionBuilder =
    PointsTableCompanion Function({
      Value<int> id,
      Value<int> totalPoints,
      Value<int> streakDays,
      Value<DateTime?> lastActiveDate,
    });
typedef $$PointsTableTableUpdateCompanionBuilder =
    PointsTableCompanion Function({
      Value<int> id,
      Value<int> totalPoints,
      Value<int> streakDays,
      Value<DateTime?> lastActiveDate,
    });

class $$PointsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PointsTableTable> {
  $$PointsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPoints => $composableBuilder(
    column: $table.totalPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streakDays => $composableBuilder(
    column: $table.streakDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActiveDate => $composableBuilder(
    column: $table.lastActiveDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PointsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PointsTableTable> {
  $$PointsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPoints => $composableBuilder(
    column: $table.totalPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streakDays => $composableBuilder(
    column: $table.streakDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActiveDate => $composableBuilder(
    column: $table.lastActiveDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PointsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PointsTableTable> {
  $$PointsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get totalPoints => $composableBuilder(
    column: $table.totalPoints,
    builder: (column) => column,
  );

  GeneratedColumn<int> get streakDays => $composableBuilder(
    column: $table.streakDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastActiveDate => $composableBuilder(
    column: $table.lastActiveDate,
    builder: (column) => column,
  );
}

class $$PointsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PointsTableTable,
          PointsTableData,
          $$PointsTableTableFilterComposer,
          $$PointsTableTableOrderingComposer,
          $$PointsTableTableAnnotationComposer,
          $$PointsTableTableCreateCompanionBuilder,
          $$PointsTableTableUpdateCompanionBuilder,
          (
            PointsTableData,
            BaseReferences<_$AppDatabase, $PointsTableTable, PointsTableData>,
          ),
          PointsTableData,
          PrefetchHooks Function()
        > {
  $$PointsTableTableTableManager(_$AppDatabase db, $PointsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PointsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PointsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PointsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> totalPoints = const Value.absent(),
                Value<int> streakDays = const Value.absent(),
                Value<DateTime?> lastActiveDate = const Value.absent(),
              }) => PointsTableCompanion(
                id: id,
                totalPoints: totalPoints,
                streakDays: streakDays,
                lastActiveDate: lastActiveDate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> totalPoints = const Value.absent(),
                Value<int> streakDays = const Value.absent(),
                Value<DateTime?> lastActiveDate = const Value.absent(),
              }) => PointsTableCompanion.insert(
                id: id,
                totalPoints: totalPoints,
                streakDays: streakDays,
                lastActiveDate: lastActiveDate,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PointsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PointsTableTable,
      PointsTableData,
      $$PointsTableTableFilterComposer,
      $$PointsTableTableOrderingComposer,
      $$PointsTableTableAnnotationComposer,
      $$PointsTableTableCreateCompanionBuilder,
      $$PointsTableTableUpdateCompanionBuilder,
      (
        PointsTableData,
        BaseReferences<_$AppDatabase, $PointsTableTable, PointsTableData>,
      ),
      PointsTableData,
      PrefetchHooks Function()
    >;
typedef $$SurveyResponsesTableTableCreateCompanionBuilder =
    SurveyResponsesTableCompanion Function({
      Value<int> id,
      required int surveyId,
      required int questionId,
      required String responseValue,
      required DateTime submittedAt,
    });
typedef $$SurveyResponsesTableTableUpdateCompanionBuilder =
    SurveyResponsesTableCompanion Function({
      Value<int> id,
      Value<int> surveyId,
      Value<int> questionId,
      Value<String> responseValue,
      Value<DateTime> submittedAt,
    });

class $$SurveyResponsesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SurveyResponsesTableTable> {
  $$SurveyResponsesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get surveyId => $composableBuilder(
    column: $table.surveyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get responseValue => $composableBuilder(
    column: $table.responseValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SurveyResponsesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SurveyResponsesTableTable> {
  $$SurveyResponsesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get surveyId => $composableBuilder(
    column: $table.surveyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get responseValue => $composableBuilder(
    column: $table.responseValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SurveyResponsesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SurveyResponsesTableTable> {
  $$SurveyResponsesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get surveyId =>
      $composableBuilder(column: $table.surveyId, builder: (column) => column);

  GeneratedColumn<int> get questionId => $composableBuilder(
    column: $table.questionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get responseValue => $composableBuilder(
    column: $table.responseValue,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => column,
  );
}

class $$SurveyResponsesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SurveyResponsesTableTable,
          SurveyResponsesTableData,
          $$SurveyResponsesTableTableFilterComposer,
          $$SurveyResponsesTableTableOrderingComposer,
          $$SurveyResponsesTableTableAnnotationComposer,
          $$SurveyResponsesTableTableCreateCompanionBuilder,
          $$SurveyResponsesTableTableUpdateCompanionBuilder,
          (
            SurveyResponsesTableData,
            BaseReferences<
              _$AppDatabase,
              $SurveyResponsesTableTable,
              SurveyResponsesTableData
            >,
          ),
          SurveyResponsesTableData,
          PrefetchHooks Function()
        > {
  $$SurveyResponsesTableTableTableManager(
    _$AppDatabase db,
    $SurveyResponsesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SurveyResponsesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SurveyResponsesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SurveyResponsesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> surveyId = const Value.absent(),
                Value<int> questionId = const Value.absent(),
                Value<String> responseValue = const Value.absent(),
                Value<DateTime> submittedAt = const Value.absent(),
              }) => SurveyResponsesTableCompanion(
                id: id,
                surveyId: surveyId,
                questionId: questionId,
                responseValue: responseValue,
                submittedAt: submittedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int surveyId,
                required int questionId,
                required String responseValue,
                required DateTime submittedAt,
              }) => SurveyResponsesTableCompanion.insert(
                id: id,
                surveyId: surveyId,
                questionId: questionId,
                responseValue: responseValue,
                submittedAt: submittedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SurveyResponsesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SurveyResponsesTableTable,
      SurveyResponsesTableData,
      $$SurveyResponsesTableTableFilterComposer,
      $$SurveyResponsesTableTableOrderingComposer,
      $$SurveyResponsesTableTableAnnotationComposer,
      $$SurveyResponsesTableTableCreateCompanionBuilder,
      $$SurveyResponsesTableTableUpdateCompanionBuilder,
      (
        SurveyResponsesTableData,
        BaseReferences<
          _$AppDatabase,
          $SurveyResponsesTableTable,
          SurveyResponsesTableData
        >,
      ),
      SurveyResponsesTableData,
      PrefetchHooks Function()
    >;
typedef $$SpeakupSubmissionsTableTableCreateCompanionBuilder =
    SpeakupSubmissionsTableCompanion Function({
      Value<int> id,
      required String reference,
      required String category,
      required String body,
      required DateTime submittedAt,
    });
typedef $$SpeakupSubmissionsTableTableUpdateCompanionBuilder =
    SpeakupSubmissionsTableCompanion Function({
      Value<int> id,
      Value<String> reference,
      Value<String> category,
      Value<String> body,
      Value<DateTime> submittedAt,
    });

class $$SpeakupSubmissionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SpeakupSubmissionsTableTable> {
  $$SpeakupSubmissionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SpeakupSubmissionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeakupSubmissionsTableTable> {
  $$SpeakupSubmissionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SpeakupSubmissionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeakupSubmissionsTableTable> {
  $$SpeakupSubmissionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => column,
  );
}

class $$SpeakupSubmissionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpeakupSubmissionsTableTable,
          SpeakupSubmissionsTableData,
          $$SpeakupSubmissionsTableTableFilterComposer,
          $$SpeakupSubmissionsTableTableOrderingComposer,
          $$SpeakupSubmissionsTableTableAnnotationComposer,
          $$SpeakupSubmissionsTableTableCreateCompanionBuilder,
          $$SpeakupSubmissionsTableTableUpdateCompanionBuilder,
          (
            SpeakupSubmissionsTableData,
            BaseReferences<
              _$AppDatabase,
              $SpeakupSubmissionsTableTable,
              SpeakupSubmissionsTableData
            >,
          ),
          SpeakupSubmissionsTableData,
          PrefetchHooks Function()
        > {
  $$SpeakupSubmissionsTableTableTableManager(
    _$AppDatabase db,
    $SpeakupSubmissionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeakupSubmissionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SpeakupSubmissionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SpeakupSubmissionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> submittedAt = const Value.absent(),
              }) => SpeakupSubmissionsTableCompanion(
                id: id,
                reference: reference,
                category: category,
                body: body,
                submittedAt: submittedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String reference,
                required String category,
                required String body,
                required DateTime submittedAt,
              }) => SpeakupSubmissionsTableCompanion.insert(
                id: id,
                reference: reference,
                category: category,
                body: body,
                submittedAt: submittedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SpeakupSubmissionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpeakupSubmissionsTableTable,
      SpeakupSubmissionsTableData,
      $$SpeakupSubmissionsTableTableFilterComposer,
      $$SpeakupSubmissionsTableTableOrderingComposer,
      $$SpeakupSubmissionsTableTableAnnotationComposer,
      $$SpeakupSubmissionsTableTableCreateCompanionBuilder,
      $$SpeakupSubmissionsTableTableUpdateCompanionBuilder,
      (
        SpeakupSubmissionsTableData,
        BaseReferences<
          _$AppDatabase,
          $SpeakupSubmissionsTableTable,
          SpeakupSubmissionsTableData
        >,
      ),
      SpeakupSubmissionsTableData,
      PrefetchHooks Function()
    >;
typedef $$DailyBoostLogsTableTableCreateCompanionBuilder =
    DailyBoostLogsTableCompanion Function({
      required DateTime date,
      Value<int> steps,
      Value<int> hydrationCups,
      Value<int> sleepHours,
      Value<bool> moodLogged,
      Value<int> rowid,
    });
typedef $$DailyBoostLogsTableTableUpdateCompanionBuilder =
    DailyBoostLogsTableCompanion Function({
      Value<DateTime> date,
      Value<int> steps,
      Value<int> hydrationCups,
      Value<int> sleepHours,
      Value<bool> moodLogged,
      Value<int> rowid,
    });

class $$DailyBoostLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $DailyBoostLogsTableTable> {
  $$DailyBoostLogsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hydrationCups => $composableBuilder(
    column: $table.hydrationCups,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get moodLogged => $composableBuilder(
    column: $table.moodLogged,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyBoostLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyBoostLogsTableTable> {
  $$DailyBoostLogsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hydrationCups => $composableBuilder(
    column: $table.hydrationCups,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get moodLogged => $composableBuilder(
    column: $table.moodLogged,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyBoostLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyBoostLogsTableTable> {
  $$DailyBoostLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<int> get hydrationCups => $composableBuilder(
    column: $table.hydrationCups,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get moodLogged => $composableBuilder(
    column: $table.moodLogged,
    builder: (column) => column,
  );
}

class $$DailyBoostLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyBoostLogsTableTable,
          DailyBoostLogsTableData,
          $$DailyBoostLogsTableTableFilterComposer,
          $$DailyBoostLogsTableTableOrderingComposer,
          $$DailyBoostLogsTableTableAnnotationComposer,
          $$DailyBoostLogsTableTableCreateCompanionBuilder,
          $$DailyBoostLogsTableTableUpdateCompanionBuilder,
          (
            DailyBoostLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $DailyBoostLogsTableTable,
              DailyBoostLogsTableData
            >,
          ),
          DailyBoostLogsTableData,
          PrefetchHooks Function()
        > {
  $$DailyBoostLogsTableTableTableManager(
    _$AppDatabase db,
    $DailyBoostLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyBoostLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyBoostLogsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DailyBoostLogsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> date = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<int> hydrationCups = const Value.absent(),
                Value<int> sleepHours = const Value.absent(),
                Value<bool> moodLogged = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyBoostLogsTableCompanion(
                date: date,
                steps: steps,
                hydrationCups: hydrationCups,
                sleepHours: sleepHours,
                moodLogged: moodLogged,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime date,
                Value<int> steps = const Value.absent(),
                Value<int> hydrationCups = const Value.absent(),
                Value<int> sleepHours = const Value.absent(),
                Value<bool> moodLogged = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyBoostLogsTableCompanion.insert(
                date: date,
                steps: steps,
                hydrationCups: hydrationCups,
                sleepHours: sleepHours,
                moodLogged: moodLogged,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyBoostLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyBoostLogsTableTable,
      DailyBoostLogsTableData,
      $$DailyBoostLogsTableTableFilterComposer,
      $$DailyBoostLogsTableTableOrderingComposer,
      $$DailyBoostLogsTableTableAnnotationComposer,
      $$DailyBoostLogsTableTableCreateCompanionBuilder,
      $$DailyBoostLogsTableTableUpdateCompanionBuilder,
      (
        DailyBoostLogsTableData,
        BaseReferences<
          _$AppDatabase,
          $DailyBoostLogsTableTable,
          DailyBoostLogsTableData
        >,
      ),
      DailyBoostLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$MindfulStreaksTableTableCreateCompanionBuilder =
    MindfulStreaksTableCompanion Function({
      required DateTime date,
      Value<bool> completed,
      Value<int> rowid,
    });
typedef $$MindfulStreaksTableTableUpdateCompanionBuilder =
    MindfulStreaksTableCompanion Function({
      Value<DateTime> date,
      Value<bool> completed,
      Value<int> rowid,
    });

class $$MindfulStreaksTableTableFilterComposer
    extends Composer<_$AppDatabase, $MindfulStreaksTableTable> {
  $$MindfulStreaksTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MindfulStreaksTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MindfulStreaksTableTable> {
  $$MindfulStreaksTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MindfulStreaksTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MindfulStreaksTableTable> {
  $$MindfulStreaksTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);
}

class $$MindfulStreaksTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MindfulStreaksTableTable,
          MindfulStreaksTableData,
          $$MindfulStreaksTableTableFilterComposer,
          $$MindfulStreaksTableTableOrderingComposer,
          $$MindfulStreaksTableTableAnnotationComposer,
          $$MindfulStreaksTableTableCreateCompanionBuilder,
          $$MindfulStreaksTableTableUpdateCompanionBuilder,
          (
            MindfulStreaksTableData,
            BaseReferences<
              _$AppDatabase,
              $MindfulStreaksTableTable,
              MindfulStreaksTableData
            >,
          ),
          MindfulStreaksTableData,
          PrefetchHooks Function()
        > {
  $$MindfulStreaksTableTableTableManager(
    _$AppDatabase db,
    $MindfulStreaksTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MindfulStreaksTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MindfulStreaksTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MindfulStreaksTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> date = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MindfulStreaksTableCompanion(
                date: date,
                completed: completed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime date,
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MindfulStreaksTableCompanion.insert(
                date: date,
                completed: completed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MindfulStreaksTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MindfulStreaksTableTable,
      MindfulStreaksTableData,
      $$MindfulStreaksTableTableFilterComposer,
      $$MindfulStreaksTableTableOrderingComposer,
      $$MindfulStreaksTableTableAnnotationComposer,
      $$MindfulStreaksTableTableCreateCompanionBuilder,
      $$MindfulStreaksTableTableUpdateCompanionBuilder,
      (
        MindfulStreaksTableData,
        BaseReferences<
          _$AppDatabase,
          $MindfulStreaksTableTable,
          MindfulStreaksTableData
        >,
      ),
      MindfulStreaksTableData,
      PrefetchHooks Function()
    >;
typedef $$PoliciesTableTableCreateCompanionBuilder =
    PoliciesTableCompanion Function({
      Value<int> id,
      required String title,
      required String category,
      Value<String> body,
      required DateTime lastUpdated,
    });
typedef $$PoliciesTableTableUpdateCompanionBuilder =
    PoliciesTableCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> category,
      Value<String> body,
      Value<DateTime> lastUpdated,
    });

class $$PoliciesTableTableFilterComposer
    extends Composer<_$AppDatabase, $PoliciesTableTable> {
  $$PoliciesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PoliciesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PoliciesTableTable> {
  $$PoliciesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PoliciesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PoliciesTableTable> {
  $$PoliciesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => column,
  );
}

class $$PoliciesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PoliciesTableTable,
          PoliciesTableData,
          $$PoliciesTableTableFilterComposer,
          $$PoliciesTableTableOrderingComposer,
          $$PoliciesTableTableAnnotationComposer,
          $$PoliciesTableTableCreateCompanionBuilder,
          $$PoliciesTableTableUpdateCompanionBuilder,
          (
            PoliciesTableData,
            BaseReferences<
              _$AppDatabase,
              $PoliciesTableTable,
              PoliciesTableData
            >,
          ),
          PoliciesTableData,
          PrefetchHooks Function()
        > {
  $$PoliciesTableTableTableManager(_$AppDatabase db, $PoliciesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PoliciesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PoliciesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PoliciesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> lastUpdated = const Value.absent(),
              }) => PoliciesTableCompanion(
                id: id,
                title: title,
                category: category,
                body: body,
                lastUpdated: lastUpdated,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String category,
                Value<String> body = const Value.absent(),
                required DateTime lastUpdated,
              }) => PoliciesTableCompanion.insert(
                id: id,
                title: title,
                category: category,
                body: body,
                lastUpdated: lastUpdated,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PoliciesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PoliciesTableTable,
      PoliciesTableData,
      $$PoliciesTableTableFilterComposer,
      $$PoliciesTableTableOrderingComposer,
      $$PoliciesTableTableAnnotationComposer,
      $$PoliciesTableTableCreateCompanionBuilder,
      $$PoliciesTableTableUpdateCompanionBuilder,
      (
        PoliciesTableData,
        BaseReferences<_$AppDatabase, $PoliciesTableTable, PoliciesTableData>,
      ),
      PoliciesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$NewslettersTableTableTableManager get newslettersTable =>
      $$NewslettersTableTableTableManager(_db, _db.newslettersTable);
  $$EventsTableTableTableManager get eventsTable =>
      $$EventsTableTableTableManager(_db, _db.eventsTable);
  $$BranchesTableTableTableManager get branchesTable =>
      $$BranchesTableTableTableManager(_db, _db.branchesTable);
  $$RecognitionsTableTableTableManager get recognitionsTable =>
      $$RecognitionsTableTableTableManager(_db, _db.recognitionsTable);
  $$ShoutOutsTableTableTableManager get shoutOutsTable =>
      $$ShoutOutsTableTableTableManager(_db, _db.shoutOutsTable);
  $$EmployeesTableTableTableManager get employeesTable =>
      $$EmployeesTableTableTableManager(_db, _db.employeesTable);
  $$MoodEntriesTableTableTableManager get moodEntriesTable =>
      $$MoodEntriesTableTableTableManager(_db, _db.moodEntriesTable);
  $$JournalEntriesTableTableTableManager get journalEntriesTable =>
      $$JournalEntriesTableTableTableManager(_db, _db.journalEntriesTable);
  $$MissionProgressTableTableTableManager get missionProgressTable =>
      $$MissionProgressTableTableTableManager(_db, _db.missionProgressTable);
  $$EarnedBadgesTableTableTableManager get earnedBadgesTable =>
      $$EarnedBadgesTableTableTableManager(_db, _db.earnedBadgesTable);
  $$PointsTableTableTableManager get pointsTable =>
      $$PointsTableTableTableManager(_db, _db.pointsTable);
  $$SurveyResponsesTableTableTableManager get surveyResponsesTable =>
      $$SurveyResponsesTableTableTableManager(_db, _db.surveyResponsesTable);
  $$SpeakupSubmissionsTableTableTableManager get speakupSubmissionsTable =>
      $$SpeakupSubmissionsTableTableTableManager(
        _db,
        _db.speakupSubmissionsTable,
      );
  $$DailyBoostLogsTableTableTableManager get dailyBoostLogsTable =>
      $$DailyBoostLogsTableTableTableManager(_db, _db.dailyBoostLogsTable);
  $$MindfulStreaksTableTableTableManager get mindfulStreaksTable =>
      $$MindfulStreaksTableTableTableManager(_db, _db.mindfulStreaksTable);
  $$PoliciesTableTableTableManager get policiesTable =>
      $$PoliciesTableTableTableManager(_db, _db.policiesTable);
}
