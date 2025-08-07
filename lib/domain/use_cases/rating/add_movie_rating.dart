import 'package:filmeo/domain/features/rating/models/rating_response.dart';
import 'package:filmeo/domain/features/rating/rating_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddMovieRating {
  // The repository is injected via the constructor.
  AddMovieRating(this._ratingRepository);

  final RatingRepository _ratingRepository;

  /// Adds a rating to a movie.
  /// This Use Case delegates the operation directly to the repository.
  Future<RatingResponse> call({
    required int movieId,
    required double rating,
  }) async {
    return _ratingRepository.addMovieRating(
      movieId: movieId,
      rating: rating,
    );
  }
}
