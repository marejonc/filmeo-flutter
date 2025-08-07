import 'package:filmeo/data/actors/dtos/actor_image_dto.dart';
import 'package:filmeo/domain/features/actors/models/actor_images.dart';
import 'package:json_annotation/json_annotation.dart';

part 'actor_images_response_dto.g.dart';

@JsonSerializable()
class ActorImagesResponseDto {
  const ActorImagesResponseDto({
    required this.id,
    required this.profiles,
  });

  factory ActorImagesResponseDto.fromJson(Map<String, dynamic> json) => _$ActorImagesResponseDtoFromJson(json);

  final int id;
  final List<ActorImageDto> profiles;

  Map<String, dynamic> toJson() => _$ActorImagesResponseDtoToJson(this);

  ActorImages toDomain() {
    return ActorImages(
      id: id,
      profiles: profiles.map((dto) => dto.toDomain()).toList(),
    );
  }
}
