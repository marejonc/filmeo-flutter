import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:filmeo/domain/features/movies/movies_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SearchMovies {
  SearchMovies(this._moviesRepository);

  final MoviesRepository _moviesRepository;

  /// Searches for movies based on a query string.
  /// This Use Case delegates the search operation directly to the repository.
  Future<PaginatedMoviesResult> call({
    required String query,
    bool includeAdult = false,
    int page = 1,
  }) async {
    return await _moviesRepository.searchMovies(
      query: query,
      includeAdult: includeAdult,
      page: page,
    );
  }
}
