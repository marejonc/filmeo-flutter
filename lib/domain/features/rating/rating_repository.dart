import 'package:filmeo/domain/features/rating/models/movie_account_states.dart';
import 'package:filmeo/domain/features/rating/models/rating_response.dart';

abstract interface class RatingRepository {
  /// Gets the rating, watchlist and favourite status of a movie for the authenticated user.
  Future<MovieAccountStates> getMovieAccountStates(int movieId);

  /// Adds or removes a movie to/from the user's favorites.
  Future<RatingResponse> toggleFavorite({
    required int movieId,
    required bool isFavorite,
  });

  /// Adds or removes a movie to/from the user's watchlist.
  Future<RatingResponse> toggleWatchlist({
    required int movieId,
    required bool isInWatchlist,
  });

  /// Adds a rating to a movie.
  Future<RatingResponse> addMovieRating({
    required int movieId,
    required double rating,
  });
}
