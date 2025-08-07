import 'package:filmeo/domain/features/movies/models/movie.dart';

class WatchlistMoviesResponse {
  WatchlistMoviesResponse({
    required this.page,
    required this.movies,
    required this.totalPages,
    required this.totalResults,
  });

  final int page;
  final List<Movie> movies;
  final int totalPages;
  final int totalResults;
}
