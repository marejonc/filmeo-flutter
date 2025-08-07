import 'package:filmeo/domain/features/movie_details/models/movie_credits.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';

abstract interface class MovieDetailsRepository {
  /// Fetches detailed information about a movie by its ID.
  Future<MovieDetails> getMovieDetails(int movieId);

  /// Fetches the cast and crew information for a movie by its ID.
  Future<MovieCredits> getMovieCredits(int movieId);

  /// Fetches similar movies for a given movie ID.
  Future<PaginatedMoviesResult> getSimilarMovies(int movieId);
}
