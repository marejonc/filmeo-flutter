import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';

abstract interface class MoviesRepository {
  Future<PaginatedMoviesResult> getPopularMovies({
    int page = 1,
  });

  Future<PaginatedMoviesResult> getTopRatedMovies({
    int page = 1,
  });

  Future<PaginatedMoviesResult> getNowPlayingMovies({
    int page = 1,
  });

  Future<PaginatedMoviesResult> getUpcomingMovies({
    int page = 1,
  });

  Future<PaginatedMoviesResult> searchMovies({
    required String query,
    bool includeAdult = false,
    int page = 1,
  });

  Future<PaginatedMoviesResult> discoverMoviesByGenre({
    required String genreIds,
    int page = 1,
    bool includeAdult = false,
  });
}
