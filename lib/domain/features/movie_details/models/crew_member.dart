import 'package:filmeo/domain/features/movie_details/models/movie_crew_type.dart';

class CrewMember {
  const CrewMember({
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
    required this.profilePath,
    required this.crewType,
  });

  final bool adult;
  final int gender;
  final int id;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String? profilePath;
  final String creditId;
  final String department;
  final String job;
  final MovieCrewType crewType;
}
