import 'package:filmeo/domain/features/movies/models/movie.dart';

class ActorCredits {
  const ActorCredits({
    required this.id,
    required this.cast,
    required this.crew,
  });

  final int id;
  final List<Movie> cast;
  final List<Movie> crew;
}
