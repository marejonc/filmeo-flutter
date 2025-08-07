import 'package:filmeo/domain/features/rating/models/movie_account_states.dart';
import 'package:filmeo/domain/features/rating/rating_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMovieAccountStates {
  // The repository is injected via the constructor.
  GetMovieAccountStates(this._ratingRepository);

  final RatingRepository _ratingRepository;

  /// Gets the rating, watchlist and favourite status of a movie for the authenticated user.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<MovieAccountStates> call(int movieId) async {
    return _ratingRepository.getMovieAccountStates(movieId);
  }
}
