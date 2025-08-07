import 'package:chopper/chopper.dart';
import 'package:filmeo/data/actors/dtos/actor_dto.dart';
import 'package:filmeo/data/actors/dtos/actor_images_response_dto.dart';
import 'package:filmeo/data/actors/dtos/actor_movie_credits_dto.dart';
import 'package:filmeo/data/networking/unauthorized_api_client.dart';
import 'package:injectable/injectable.dart';

part 'actors_remote_data_source.chopper.dart';

@injectable
@ChopperApi()
abstract class ActorsRemoteDataSource extends ChopperService {
  @factoryMethod
  static ActorsRemoteDataSource create(UnauthorizedApiClient client) => _$ActorsRemoteDataSource(client);

  /// Fetches detailed information about an actor by their ID.
  @GET(path: '/3/person/{person_id}')
  Future<Response<ActorDto>> getActorDetails(@Path('person_id') int actorId);

  /// Fetches the movie credits for an actor.
  @GET(path: '/3/person/{person_id}/movie_credits')
  Future<Response<ActorMovieCreditsDto>> getActorMovieCredits(
    @Path('person_id') int actorId,
  );

  /// Fetches the profile images for an actor.
  @GET(path: '/3/person/{person_id}/images')
  Future<Response<ActorImagesResponseDto>> getActorImages(
    @Path('person_id') int actorId,
  );
}
