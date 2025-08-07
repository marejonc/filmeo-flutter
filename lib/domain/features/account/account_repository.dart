import 'package:filmeo/domain/features/account/models/favorite_movies_response.dart';
import 'package:filmeo/domain/features/account/models/watchlist_movies_response.dart';

abstract interface class AccountRepository {
  Future<FavoriteMoviesResponse> getFavoriteMovies(
    String accountId, {
    int page = 1,
  });

  Future<WatchlistMoviesResponse> getWatchlist(
    String accountId, {
    int page = 1,
  });
}
