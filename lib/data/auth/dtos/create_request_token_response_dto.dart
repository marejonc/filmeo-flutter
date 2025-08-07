import 'package:filmeo/domain/features/auth/models/request_token.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_request_token_response_dto.g.dart';

@JsonSerializable()
class CreateRequestTokenResponseDto {
  CreateRequestTokenResponseDto({
    required this.success,
    required this.expiresAt,
    required this.requestToken,
  });
  factory CreateRequestTokenResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CreateRequestTokenResponseDtoFromJson(json);

  final bool success;
  @JsonKey(name: 'expires_at')
  final String expiresAt;
  @JsonKey(name: 'request_token')
  final String requestToken;

  Map<String, dynamic> toJson() => _$CreateRequestTokenResponseDtoToJson(this);

  RequestToken toDomain() {
    return RequestToken(
      token: requestToken,
      expiresAt: expiresAt,
      success: success,
    );
  }
}
