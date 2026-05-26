// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletter_entity_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts between Drift entities and domain Newsletter.
//
// WHO USES ME:
//   NewslettersRepositoryImpl for cache read/write.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';

/// Converts a Drift row to a domain [Newsletter].
extension NewsletterEntityMapper on NewslettersTableData {
  Newsletter toDomain() {
    return Newsletter(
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
    );
  }
}

/// Converts a list of Drift rows to domain models.
extension NewsletterEntityListMapper on List<NewslettersTableData> {
  List<Newsletter> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [Newsletter] to a Drift companion for insertion.
extension NewsletterToEntityMapper on Newsletter {
  NewslettersTableCompanion toEntity() {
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
}
