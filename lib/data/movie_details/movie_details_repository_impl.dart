import 'package:filmeo/data/movie_details/data_sources/movie_details_remote_data_source.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_credits.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:filmeo/domain/features/movie_details/movie_details_repository.dart';
import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: MovieDetailsRepository)
class MovieDetailsRepositoryImpl implements MovieDetailsRepository {
  const MovieDetailsRepositoryImpl(this._remoteDataSource);

  final MovieDetailsRemoteDataSource _remoteDataSource;

  @override
  Future<MovieDetails> getMovieDetails(int movieId) async {
    final response = await _remoteDataSource.getMovieDetails(
      movieId,
    );

    final dto = response.body;
    if (dto == null) {
      throw Exception('Failed to fetch movie details for movie ID: $movieId');
    }

    return dto.toDomain();
  }

  @override
  Future<MovieCredits> getMovieCredits(
    int movieId,
  ) async {
    final response = await _remoteDataSource.getMovieCredits(
      movieId,
    );

    final dto = response.body;
    if (dto == null) {
      throw Exception('Failed to fetch movie credits for movie ID: $movieId');
    }

    return dto.toDomain();
  }

  @override
  Future<PaginatedMoviesResult> getSimilarMovies(int movieId) async {
    final response = await _remoteDataSource.getSimilarMovies(
      movieId,
    );

    final dto = response.body;
    if (dto == null) {
      throw Exception('Failed to fetch similar movies for movie ID: $movieId');
    }

    return dto.toDomain();
  }
}
