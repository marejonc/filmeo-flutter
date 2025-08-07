import 'package:filmeo/domain/features/rating/models/rating_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'rating_response_dto.g.dart';

@JsonSerializable()
class RatingResponseDto {
  RatingResponseDto({
    required this.statusCode,
    required this.statusMessage,
  });

  factory RatingResponseDto.fromJson(Map<String, dynamic> json) => _$RatingResponseDtoFromJson(json);

  @JsonKey(name: 'status_code')
  final int statusCode;

  @JsonKey(name: 'status_message')
  final String statusMessage;

  Map<String, dynamic> toJson() => _$RatingResponseDtoToJson(this);

  RatingResponse toDomain() {
    return RatingResponse(
      statusCode: statusCode,
      statusMessage: statusMessage,
      success: statusCode == 1 || statusCode == 12 || statusCode == 13,
    );
  }
}
