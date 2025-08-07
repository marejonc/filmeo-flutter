import 'package:chopper/chopper.dart';
import 'package:filmeo/data/actors/dtos/actor_dto.dart';
import 'package:filmeo/data/actors/dtos/actor_images_response_dto.dart';
import 'package:filmeo/data/actors/dtos/actor_movie_credits_dto.dart';
import 'package:filmeo/data/auth/dtos/create_request_token_response_dto.dart';
import 'package:filmeo/data/auth/dtos/create_session_response_dto.dart';
import 'package:filmeo/data/auth/dtos/validate_token_response_dto.dart';
import 'package:filmeo/data/movie_details/dtos/movie_credits_dto.dart';
import 'package:filmeo/data/movie_details/dtos/movie_details_dto.dart';
import 'package:filmeo/data/movies/dtos/discover_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/now_playing_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/popular_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/search_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/top_rated_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/upcoming_movies_response_dto.dart';
import 'package:filmeo/data/networking/interceptor/api_key_interceptor.dart';
import 'package:filmeo/data/networking/json_to_type_converter.dart';
import 'package:filmeo/data/networking/network_configuration.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
final class UnauthorizedApiClient extends ChopperClient {
  UnauthorizedApiClient()
    : super(
        baseUrl: NetworkConfiguration.apiUrl,
        interceptors: [ApiKeyInterceptor()],
        converter: const CustomJsonConverter({
          ActorDto: ActorDto.fromJson,
          PopularMoviesResponseDto: PopularMoviesResponseDto.fromJson,
          TopRatedMoviesResponseDto: TopRatedMoviesResponseDto.fromJson,
          NowPlayingMoviesResponseDto: NowPlayingMoviesResponseDto.fromJson,
          UpcomingMoviesResponseDto: UpcomingMoviesResponseDto.fromJson,
          SearchMoviesResponseDto: SearchMoviesResponseDto.fromJson,
          CreateRequestTokenResponseDto: CreateRequestTokenResponseDto.fromJson,
          ValidateTokenResponseDto: ValidateTokenResponseDto.fromJson,
          CreateSessionResponseDto: CreateSessionResponseDto.fromJson,
          DiscoverMoviesResponseDto: DiscoverMoviesResponseDto.fromJson,
          MovieDetailsDto: MovieDetailsDto.fromJson,
          MovieCreditsDto: MovieCreditsDto.fromJson,
          ActorMovieCreditsDto: ActorMovieCreditsDto.fromJson,
          ActorImagesResponseDto: ActorImagesResponseDto.fromJson,
        }),
      );
}
