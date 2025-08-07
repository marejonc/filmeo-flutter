import 'package:json_annotation/json_annotation.dart';

part 'validate_token_response_dto.g.dart';

@JsonSerializable()
class ValidateTokenResponseDto {
  ValidateTokenResponseDto({
    required this.success,
    required this.expiresAt,
    required this.requestToken,
  });
  factory ValidateTokenResponseDto.fromJson(Map<String, dynamic> json) => _$ValidateTokenResponseDtoFromJson(json);

  final bool success;
  @JsonKey(name: 'expires_at')
  final String expiresAt;
  @JsonKey(name: 'request_token')
  final String requestToken;

  Map<String, dynamic> toJson() => _$ValidateTokenResponseDtoToJson(this);
}
