import 'package:filmeo/domain/features/movie_details/models/cast_member.dart';
import 'package:json_annotation/json_annotation.dart';

part 'cast_member_dto.g.dart';

@JsonSerializable()
class CastMemberDto {
  CastMemberDto({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.castId,
    required this.character,
    required this.creditId,
    required this.order,
    this.profilePath,
  });

  factory CastMemberDto.fromJson(Map<String, dynamic> json) => _$CastMemberDtoFromJson(json);

  final bool adult;
  final int gender;
  final int id;
  @JsonKey(name: 'known_for_department')
  final String knownForDepartment;
  final String name;
  @JsonKey(name: 'original_name')
  final String originalName;
  final double popularity;
  @JsonKey(name: 'profile_path')
  final String? profilePath;
  @JsonKey(name: 'cast_id')
  final int castId;
  final String character;
  @JsonKey(name: 'credit_id')
  final String creditId;
  final int order;

  Map<String, dynamic> toJson() => _$CastMemberDtoToJson(this);

  CastMember toDomain() {
    return CastMember(
      adult: adult,
      gender: gender,
      id: id,
      knownForDepartment: knownForDepartment,
      name: name,
      originalName: originalName,
      popularity: popularity,
      profilePath: profilePath != null ? 'https://image.tmdb.org/t/p/w500$profilePath' : null,
      castId: castId,
      character: character,
      creditId: creditId,
      order: order,
    );
  }
}
