import 'package:filmeo/domain/features/movie_details/movie_details_repository.dart';
import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSimilarMovies {
  // The repository is injected via the constructor.
  GetSimilarMovies(this._movieDetailsRepository);

  final MovieDetailsRepository _movieDetailsRepository;

  /// Fetches similar movies for a given movie ID.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<PaginatedMoviesResult> call(int movieId) async {
    return _movieDetailsRepository.getSimilarMovies(movieId);
  }
}
