import 'package:filmeo/domain/features/movie_details/models/crew_member.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_crew_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'crew_member_dto.g.dart';

@JsonSerializable()
class CrewMemberDto {
  CrewMemberDto({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.creditId,
    required this.department,
    required this.job,
    this.profilePath,
  });

  factory CrewMemberDto.fromJson(Map<String, dynamic> json) => _$CrewMemberDtoFromJson(json);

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
  @JsonKey(name: 'credit_id')
  final String creditId;
  final String department;
  final String job;

  Map<String, dynamic> toJson() => _$CrewMemberDtoToJson(this);

  CrewMember toDomain() {
    return CrewMember(
      adult: adult,
      gender: gender,
      id: id,
      knownForDepartment: knownForDepartment,
      name: name,
      originalName: originalName,
      popularity: popularity,
      profilePath: profilePath != null ? 'https://image.tmdb.org/t/p/w500$profilePath' : null,
      creditId: creditId,
      department: department,
      job: job,
      crewType: MovieCrewType.fromString(department),
    );
  }
}
