import 'package:filmeo/domain/features/movie_details/models/cast_member.dart';
import 'package:filmeo/domain/features/movie_details/models/crew_member.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_crew_type.dart';

class MovieCredits {
  const MovieCredits({
    required this.id,
    required this.cast,
    required this.crew,
  });

  final int id;
  final List<CastMember> cast;
  final List<CrewMember> crew;

  List<CrewMember> get directors {
    return crew
        .where(
          (member) => member.crewType == MovieCrewType.director,
        )
        .toList();
  }

  List<CrewMember> get writers {
    return crew
        .where(
          (member) => member.crewType == MovieCrewType.writer,
        )
        .toList();
  }
}
