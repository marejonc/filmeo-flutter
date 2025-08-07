import 'package:filmeo/domain/features/actors/models/actor.dart';
import 'package:json_annotation/json_annotation.dart';

part 'actor_dto.g.dart';

@JsonSerializable()
class ActorDto {
  const ActorDto({
    required this.adult,
    required this.alsoKnownAs,
    required this.biography,
    required this.birthday,
    required this.gender,
    required this.id,
    required this.imdbId,
    required this.knownForDepartment,
    required this.name,
    required this.placeOfBirth,
    required this.popularity,
    this.deathday,
    this.homepage,
    this.profilePath,
  });

  factory ActorDto.fromJson(Map<String, dynamic> json) => _$ActorDtoFromJson(json);

  final bool adult;
  @JsonKey(name: 'also_known_as')
  final List<String> alsoKnownAs;
  final String biography;
  @JsonKey(defaultValue: '')
  final String birthday;
  @JsonKey(defaultValue: '')
  final String? deathday;
  final int gender;
  final String? homepage;
  final int id;
  @JsonKey(name: 'imdb_id')
  final String imdbId;
  @JsonKey(name: 'known_for_department')
  final String knownForDepartment;
  final String name;
  @JsonKey(name: 'place_of_birth', defaultValue: '')
  final String placeOfBirth;
  final double popularity;
  @JsonKey(name: 'profile_path')
  final String? profilePath;

  Map<String, dynamic> toJson() => _$ActorDtoToJson(this);

  Actor toDomain() {
    return Actor(
      id: id,
      name: name,
      biography: biography,
      birthday: birthday,
      deathday: deathday,
      gender: gender,
      homepage: homepage,
      knownForDepartment: knownForDepartment,
      placeOfBirth: placeOfBirth,
      popularity: popularity,
      alsoKnownAs: alsoKnownAs,
      adult: adult,
      imdbId: imdbId,
      profilePath: profilePath,
    );
  }
}
