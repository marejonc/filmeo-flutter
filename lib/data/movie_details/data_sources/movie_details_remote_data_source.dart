import 'package:chopper/chopper.dart';
import 'package:filmeo/data/movie_details/dtos/movie_credits_dto.dart';
import 'package:filmeo/data/movie_details/dtos/movie_details_dto.dart';
import 'package:filmeo/data/movies/dtos/search_movies_response_dto.dart';
import 'package:filmeo/data/networking/unauthorized_api_client.dart';
import 'package:injectable/injectable.dart';

part 'movie_details_remote_data_source.chopper.dart';

@injectable
@ChopperApi()
abstract class MovieDetailsRemoteDataSource extends ChopperService {
  @factoryMethod
  static MovieDetailsRemoteDataSource create(UnauthorizedApiClient client) => _$MovieDetailsRemoteDataSource(client);

  /// Fetches detailed information about a movie by its ID.
  @GET(path: '/3/movie/{movie_id}')
  Future<Response<MovieDetailsDto>> getMovieDetails(
    @Path('movie_id') int movieId,
  );

  /// Fetches the cast and crew information for a movie by its ID.
  @GET(path: '/3/movie/{movie_id}/credits')
  Future<Response<MovieCreditsDto>> getMovieCredits(
    @Path('movie_id') int movieId,
  );

  /// Fetches similar movies based on genres and keywords.
  @GET(path: '/3/movie/{movie_id}/similar')
  Future<Response<SearchMoviesResponseDto>> getSimilarMovies(
    @Path('movie_id') int movieId,
  );
}
