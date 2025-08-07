import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:filmeo/domain/features/movies/movies_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMoviesByGenre {
  GetMoviesByGenre(this._moviesRepository);

  final MoviesRepository _moviesRepository;

  /// Fetches movies filtered by genre ID.
  Future<PaginatedMoviesResult> call({
    required int genreId,
    int page = 1,
    bool includeAdult = false,
  }) async {
    return await _moviesRepository.discoverMoviesByGenre(
      genreIds: genreId.toString(),
      page: page,
      includeAdult: includeAdult,
    );
  }
}
