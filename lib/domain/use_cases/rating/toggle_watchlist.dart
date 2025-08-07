import 'package:filmeo/domain/features/rating/models/rating_response.dart';
import 'package:filmeo/domain/features/rating/rating_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ToggleWatchlist {
  // The repository is injected via the constructor.
  ToggleWatchlist(this._ratingRepository);

  final RatingRepository _ratingRepository;

  /// Adds or removes a movie to/from the user's watchlist.
  /// This Use Case delegates the operation directly to the repository.
  Future<RatingResponse> call({
    required int movieId,
    required bool isInWatchlist,
  }) async {
    return _ratingRepository.toggleWatchlist(
      movieId: movieId,
      isInWatchlist: isInWatchlist,
    );
  }
}
