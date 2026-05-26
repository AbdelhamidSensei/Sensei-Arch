import 'package:freezed_annotation/freezed_annotation.dart';

part 'policy_dto.freezed.dart';
part 'policy_dto.g.dart';

/// DTO matching the server JSON for an HR policy.
@freezed
class PolicyDto with _$PolicyDto {
  const factory PolicyDto({
    required int id,
    required String title,
    required String category,
    required String body,
    required String lastUpdated,
  }) = _PolicyDto;

  factory PolicyDto.fromJson(Map<String, dynamic> json) =>
      _$PolicyDtoFromJson(json);
}
