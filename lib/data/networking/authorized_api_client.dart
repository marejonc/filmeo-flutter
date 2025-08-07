import 'package:chopper/chopper.dart';
import 'package:filmeo/data/account/dtos/favorite_movies_response_dto.dart';
import 'package:filmeo/data/account/dtos/watchlist_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/movie_dto.dart';
import 'package:filmeo/data/networking/interceptor/api_key_interceptor.dart';
import 'package:filmeo/data/networking/json_to_type_converter.dart';
import 'package:filmeo/data/networking/network_configuration.dart';
import 'package:filmeo/data/rating/dtos/add_rating_request_dto.dart';
import 'package:filmeo/data/rating/dtos/movie_account_states_dto.dart';
import 'package:filmeo/data/rating/dtos/rating_response_dto.dart';
import 'package:filmeo/domain/features/auth/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
final class AuthorizedApiClient extends ChopperClient {
  AuthorizedApiClient(AuthRepository authRepository)
    : super(
        baseUrl: NetworkConfiguration.apiUrl,
        converter: const CustomJsonConverter({
          MovieDto: MovieDto.fromJson,
          FavoriteMoviesResponseDto: FavoriteMoviesResponseDto.fromJson,
          WatchlistMoviesResponseDto: WatchlistMoviesResponseDto.fromJson,
          AddRatingRequestDto: AddRatingRequestDto.fromJson,
          MovieAccountStatesDto: MovieAccountStatesDto.fromJson,
          RatingResponseDto: RatingResponseDto.fromJson,
        }),
        interceptors: [
          ApiKeyInterceptor(),
          HttpLoggingInterceptor(),
        ],
      );
}
