import 'package:json_annotation/json_annotation.dart';

part 'create_session_request_dto.g.dart';

@JsonSerializable()
class CreateSessionRequestDto {
  CreateSessionRequestDto({required this.requestToken});
  factory CreateSessionRequestDto.fromJson(Map<String, dynamic> json) => _$CreateSessionRequestDtoFromJson(json);

  @JsonKey(name: 'request_token')
  final String requestToken;

  Map<String, dynamic> toJson() => _$CreateSessionRequestDtoToJson(this);
}
