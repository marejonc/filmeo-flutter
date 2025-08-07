import 'package:filmeo/data/movies/movies_remote_data_source.dart';
import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:filmeo/domain/features/movies/movies_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: MoviesRepository)
class MoviesRepositoryImpl implements MoviesRepository {
  MoviesRepositoryImpl(this._remoteDataSource);
  final MoviesRemoteDataSource _remoteDataSource;

  @override
  Future<PaginatedMoviesResult> getPopularMovies({
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getPopularMovies(
      page: page,
    );

    final responseBody = response.body;
    if (responseBody == null) {
      return const PaginatedMoviesResult(
        movies: [],
        currentPage: 1,
        totalPages: 0,
        totalResults: 0,
      );
    }

    return responseBody.toDomain();
  }

  @override
  Future<PaginatedMoviesResult> getTopRatedMovies({
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getTopRatedMovies(
      page: page,
    );

    final responseBody = response.body;
    if (responseBody == null) {
      return const PaginatedMoviesResult(
        movies: [],
        currentPage: 1,
        totalPages: 0,
        totalResults: 0,
      );
    }

    return responseBody.toDomain();
  }

  @override
  Future<PaginatedMoviesResult> getNowPlayingMovies({
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getNowPlayingMovies(
      page: page,
    );

    final responseBody = response.body;
    if (responseBody == null) {
      return const PaginatedMoviesResult(
        movies: [],
        currentPage: 1,
        totalPages: 0,
        totalResults: 0,
      );
    }

    return responseBody.toDomain();
  }

  @override
  Future<PaginatedMoviesResult> getUpcomingMovies({
    int page = 1,
  }) async {
    final response = await _remoteDataSource.getUpcomingMovies(
      page: page,
    );

    final responseBody = response.body;
    if (responseBody == null) {
      return const PaginatedMoviesResult(
        movies: [],
        currentPage: 1,
        totalPages: 0,
        totalResults: 0,
      );
    }

    return responseBody.toDomain();
  }

  @override
  Future<PaginatedMoviesResult> searchMovies({
    required String query,
    bool includeAdult = false,
    int page = 1,
  }) async {
    final response = await _remoteDataSource.searchMovies(
      query: query,
      includeAdult: includeAdult,
      page: page,
    );

    final responseBody = response.body;
    if (responseBody == null) {
      return const PaginatedMoviesResult(
        movies: [],
        currentPage: 1,
        totalPages: 0,
        totalResults: 0,
      );
    }

    return responseBody.toDomain();
  }

  @override
  Future<PaginatedMoviesResult> discoverMoviesByGenre({
    required String genreIds,
    int page = 1,
    bool includeAdult = false,
  }) async {
    final response = await _remoteDataSource.discoverMovies(
      page: page,
      includeAdult: includeAdult,
    );

    final responseBody = response.body;
    if (responseBody == null) {
      return const PaginatedMoviesResult(
        movies: [],
        currentPage: 1,
        totalPages: 0,
        totalResults: 0,
      );
    }

    return responseBody.toDomain();
  }
}
