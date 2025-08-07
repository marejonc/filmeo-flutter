import 'package:json_annotation/json_annotation.dart';

part 'add_rating_request_dto.g.dart';

@JsonSerializable()
class AddRatingRequestDto {
  AddRatingRequestDto({
    required this.value,
  });

  factory AddRatingRequestDto.fromJson(Map<String, dynamic> json) => _$AddRatingRequestDtoFromJson(json);

  final double value;

  Map<String, dynamic> toJson() => _$AddRatingRequestDtoToJson(this);
}
