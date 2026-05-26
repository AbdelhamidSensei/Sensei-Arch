import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';

extension PolicyEntityMapper on PoliciesTableData {
  Policy toDomain() => Policy(id: id, title: title, category: category, body: body, lastUpdated: lastUpdated);
}

extension PolicyEntityListMapper on List<PoliciesTableData> {
  List<Policy> toDomain() => map((e) => e.toDomain()).toList();
}

extension PolicyToEntityMapper on Policy {
  PoliciesTableCompanion toEntity() => PoliciesTableCompanion(
    id: Value(id), title: Value(title), category: Value(category), body: Value(body), lastUpdated: Value(lastUpdated),
  );
}
