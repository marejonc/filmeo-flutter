import 'package:filmeo/domain/features/actors/models/actor_image.dart';
import 'package:json_annotation/json_annotation.dart';

part 'actor_image_dto.g.dart';

@JsonSerializable()
class ActorImageDto {
  const ActorImageDto({
    required this.aspectRatio,
    required this.height,
    required this.iso6391,
    required this.filePath,
    required this.voteAverage,
    required this.voteCount,
    required this.width,
  });

  factory ActorImageDto.fromJson(Map<String, dynamic> json) => _$ActorImageDtoFromJson(json);

  @JsonKey(name: 'aspect_ratio')
  final double aspectRatio;
  final int height;
  @JsonKey(name: 'iso_639_1')
  final String? iso6391;
  @JsonKey(name: 'file_path')
  final String filePath;
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @JsonKey(name: 'vote_count')
  final int voteCount;
  final int width;

  Map<String, dynamic> toJson() => _$ActorImageDtoToJson(this);

  ActorImage toDomain() {
    return ActorImage(
      aspectRatio: aspectRatio,
      height: height,
      width: width,
      filePath: 'https://image.tmdb.org/t/p/w500$filePath',
      voteAverage: voteAverage,
      voteCount: voteCount,
      iso6391: iso6391,
    );
  }
}
