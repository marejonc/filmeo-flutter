import 'package:filmeo/domain/features/movie_details/models/movie_credits.dart';
import 'package:filmeo/domain/features/movie_details/movie_details_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMovieCredits {
  // The repository is injected via the constructor.
  GetMovieCredits(this._movieDetailsRepository);

  final MovieDetailsRepository _movieDetailsRepository;

  /// Fetches the cast and crew information for a movie by its ID.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<MovieCredits> call(int movieId) async {
    return _movieDetailsRepository.getMovieCredits(movieId);
  }
}
