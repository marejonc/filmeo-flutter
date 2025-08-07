import 'package:filmeo/data/movies/dtos/movie_dto.dart';
import 'package:filmeo/domain/features/actors/models/actor_credits.dart';
import 'package:json_annotation/json_annotation.dart';

part 'actor_movie_credits_dto.g.dart';

@JsonSerializable()
class ActorMovieCreditsDto {
  const ActorMovieCreditsDto({
    required this.cast,
    required this.crew,
    required this.id,
  });

  factory ActorMovieCreditsDto.fromJson(Map<String, dynamic> json) => _$ActorMovieCreditsDtoFromJson(json);

  final List<MovieDto> cast;
  final List<MovieDto> crew;
  final int id;

  Map<String, dynamic> toJson() => _$ActorMovieCreditsDtoToJson(this);

  ActorCredits toDomain() {
    return ActorCredits(
      id: id,
      cast: cast.map((dto) => dto.toDomain()).toList(),
      crew: crew.map((dto) => dto.toDomain()).toList(),
    );
  }
}
