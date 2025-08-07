import 'package:chopper/chopper.dart';
import 'package:filmeo/data/movies/dtos/discover_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/now_playing_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/popular_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/search_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/top_rated_movies_response_dto.dart';
import 'package:filmeo/data/movies/dtos/upcoming_movies_response_dto.dart';
import 'package:filmeo/data/networking/unauthorized_api_client.dart';
import 'package:injectable/injectable.dart';

part 'movies_remote_data_source.chopper.dart';

@injectable
@ChopperApi()
abstract class MoviesRemoteDataSource extends ChopperService {
  @factoryMethod
  static MoviesRemoteDataSource create(UnauthorizedApiClient client) => _$MoviesRemoteDataSource(client);

  @GET(path: '/3/movie/popular')
  Future<Response<PopularMoviesResponseDto>> getPopularMovies({
    @Query('page') int page = 1,
  });

  @GET(path: '/3/movie/top_rated')
  Future<Response<TopRatedMoviesResponseDto>> getTopRatedMovies({
    @Query('page') int page = 1,
  });

  @GET(path: '/3/movie/now_playing')
  Future<Response<NowPlayingMoviesResponseDto>> getNowPlayingMovies({
    @Query('page') int page = 1,
  });

  @GET(path: '/3/movie/upcoming')
  Future<Response<UpcomingMoviesResponseDto>> getUpcomingMovies({
    @Query('page') int page = 1,
  });

  @GET(path: '/3/search/movie')
  Future<Response<SearchMoviesResponseDto>> searchMovies({
    @Query('query') required String query,
    @Query('include_adult') bool includeAdult = false,
    @Query('page') int page = 1,
  });

  @GET(path: '/3/discover/movie')
  Future<Response<DiscoverMoviesResponseDto>> discoverMovies({
    @Query('page') int page = 1,
    @Query('include_adult') bool includeAdult = false,
  });
}
