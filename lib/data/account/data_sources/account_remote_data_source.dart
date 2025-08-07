import 'package:chopper/chopper.dart';
import 'package:filmeo/data/account/dtos/favorite_movies_response_dto.dart';
import 'package:filmeo/data/account/dtos/watchlist_movies_response_dto.dart';
import 'package:filmeo/data/networking/authorized_api_client.dart';
import 'package:injectable/injectable.dart';

part 'account_remote_data_source.chopper.dart';

@injectable
@ChopperApi()
abstract class AccountRemoteDataSource extends ChopperService {
  @factoryMethod
  static AccountRemoteDataSource create(AuthorizedApiClient client) => _$AccountRemoteDataSource(client);

  @GET(path: '/3/account/{account_id}/favorite/movies')
  Future<Response<FavoriteMoviesResponseDto>> getFavoriteMovies(
    @Path('account_id') String accountId, {
    @Query('session_id') String? sessionId,
    @Query('page') int page = 1,
  });

  @GET(path: '/3/account/{account_id}/watchlist/movies')
  Future<Response<WatchlistMoviesResponseDto>> getWatchlistMovies(
    @Path('account_id') String accountId, {
    @Query('session_id') String? sessionId,
    @Query('page') int page = 1,
  });
}
