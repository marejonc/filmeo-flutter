import 'package:filmeo/data/actors/data_sources/actors_remote_data_source.dart';
import 'package:filmeo/data/actors/dtos/actor_dto.dart';
import 'package:filmeo/data/actors/dtos/actor_images_response_dto.dart';
import 'package:filmeo/data/actors/dtos/actor_movie_credits_dto.dart';
import 'package:filmeo/domain/features/actors/actors_repository.dart';
import 'package:filmeo/domain/features/actors/models/actor.dart';
import 'package:filmeo/domain/features/actors/models/actor_credits.dart';
import 'package:filmeo/domain/features/actors/models/actor_images.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ActorsRepository)
class ActorsRepositoryImpl implements ActorsRepository {
  ActorsRepositoryImpl(this._remoteDataSource);

  final ActorsRemoteDataSource _remoteDataSource;

  @override
  Future<Actor> getActorDetails(int actorId) async {
    // 1. Delegate data fetching to the data source
    final response = await _remoteDataSource.getActorDetails(
      actorId,
    );

    // 2. Extract the DTO from the response
    final ActorDto actorDto = response.body!;

    // 3. Map the DTO to a clean Domain Model
    return actorDto.toDomain();
  }

  @override
  Future<ActorCredits> getActorCredits(
    int actorId,
  ) async {
    // 1. Delegate data fetching to the data source
    final response = await _remoteDataSource.getActorMovieCredits(
      actorId,
    );

    // 2. Extract the DTO from the response
    final ActorMovieCreditsDto creditsDto = response.body!;

    // 3. Map the DTO to a clean Domain Model
    return creditsDto.toDomain();
  }

  @override
  Future<ActorImages> getActorImages(int actorId) async {
    // 1. Delegate data fetching to the data source
    final response = await _remoteDataSource.getActorImages(actorId);

    // 2. Extract the DTO from the response
    final ActorImagesResponseDto imagesDto = response.body!;

    // 3. Map the DTO to a clean Domain Model
    return imagesDto.toDomain();
  }
}
