import 'package:filmeo/data/movie_details/dtos/cast_member_dto.dart';
import 'package:filmeo/data/movie_details/dtos/crew_member_dto.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_credits.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_credits_dto.g.dart';

@JsonSerializable()
class MovieCreditsDto {
  MovieCreditsDto({
    required this.id,
    required this.cast,
    required this.crew,
  });

  factory MovieCreditsDto.fromJson(Map<String, dynamic> json) => _$MovieCreditsDtoFromJson(json);

  final int id;
  final List<CastMemberDto> cast;
  final List<CrewMemberDto> crew;

  Map<String, dynamic> toJson() => _$MovieCreditsDtoToJson(this);

  MovieCredits toDomain() {
    return MovieCredits(
      id: id,
      cast: cast.map((dto) => dto.toDomain()).toList(),
      crew: crew.map((dto) => dto.toDomain()).toList(),
    );
  }
}
