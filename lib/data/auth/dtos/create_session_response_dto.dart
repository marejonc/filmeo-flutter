import 'package:filmeo/domain/features/auth/models/auth_session.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_session_response_dto.g.dart';

@JsonSerializable()
class CreateSessionResponseDto {
  CreateSessionResponseDto({required this.success, required this.sessionId});
  factory CreateSessionResponseDto.fromJson(Map<String, dynamic> json) => _$CreateSessionResponseDtoFromJson(json);

  final bool success;
  @JsonKey(name: 'session_id')
  final String sessionId;

  Map<String, dynamic> toJson() => _$CreateSessionResponseDtoToJson(this);

  AuthSession toDomain() {
    return AuthSession(
      sessionId: sessionId,
      success: success,
    );
  }
}
