import 'package:chopper/chopper.dart';
import 'package:filmeo/data/networking/authorized_api_client.dart';
import 'package:filmeo/data/rating/dtos/add_rating_request_dto.dart';
import 'package:filmeo/data/rating/dtos/add_to_favorite_request_dto.dart';
import 'package:filmeo/data/rating/dtos/add_to_watchlist_request_dto.dart';
import 'package:filmeo/data/rating/dtos/movie_account_states_dto.dart';
import 'package:filmeo/data/rating/dtos/rating_response_dto.dart';
import 'package:injectable/injectable.dart';

part 'rating_remote_data_source.chopper.dart';

@injectable
@ChopperApi()
abstract class RatingRemoteDataSource extends ChopperService {
  @factoryMethod
  static RatingRemoteDataSource create(AuthorizedApiClient client) => _$RatingRemoteDataSource(client);

  /// Get the rating, watchlist and favourite status of a movie for the authenticated user.
  @GET(path: '/3/movie/{movie_id}/account_states')
  Future<Response<MovieAccountStatesDto>> getMovieAccountStates(
    @Path('movie_id') int movieId, {
    @Query('session_id') String? sessionId,
  });

  /// Rate a movie and save it to your rated list.
  @POST(path: '/3/movie/{movie_id}/rating')
  Future<Response<RatingResponseDto>> addMovieRating(
    @Path('movie_id') int movieId,
    @Body() AddRatingRequestDto ratingRequest, {
    @Query('session_id') String? sessionId,
  });

  /// Add a movie to the user's watchlist.
  @POST(path: '/3/account/{account_id}/watchlist')
  Future<Response<RatingResponseDto>> addToWatchlist(
    @Path('account_id') String accountId,
    @Body() AddToWatchlistRequestDto watchlistRequest, {
    @Query('session_id') String? sessionId,
  });

  /// Add a movie to the user's favorites.
  @POST(path: '/3/account/{account_id}/favorite')
  Future<Response<RatingResponseDto>> addToFavorite(
    @Path('account_id') String accountId,
    @Body() AddToFavoriteRequestDto favoriteRequest, {
    @Query('session_id') String? sessionId,
  });
}
