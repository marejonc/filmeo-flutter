import 'package:json_annotation/json_annotation.dart';

part 'validate_token_request_dto.g.dart';

@JsonSerializable()
class ValidateTokenRequestDto {
  ValidateTokenRequestDto({
    required this.username,
    required this.password,
    required this.requestToken,
  });
  factory ValidateTokenRequestDto.fromJson(Map<String, dynamic> json) => _$ValidateTokenRequestDtoFromJson(json);

  final String username;
  final String password;
  @JsonKey(name: 'request_token')
  final String requestToken;

  Map<String, dynamic> toJson() => _$ValidateTokenRequestDtoToJson(this);
}
