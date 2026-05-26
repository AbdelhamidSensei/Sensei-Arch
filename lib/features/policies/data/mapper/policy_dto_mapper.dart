import 'package:sensei/features/policies/data/remote/dto/policy_dto.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';

extension PolicyDtoMapper on PolicyDto {
  Policy toDomain() => Policy(id: id, title: title, category: category, body: body, lastUpdated: DateTime.parse(lastUpdated));
}

extension PolicyDtoListMapper on List<PolicyDto> {
  List<Policy> toDomain() => map((d) => d.toDomain()).toList();
}
