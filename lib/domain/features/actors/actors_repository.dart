import 'package:filmeo/domain/features/actors/models/actor.dart';
import 'package:filmeo/domain/features/actors/models/actor_credits.dart';
import 'package:filmeo/domain/features/actors/models/actor_images.dart';

abstract interface class ActorsRepository {
  /// Fetches detailed information about an actor by their ID.
  Future<Actor> getActorDetails(int actorId);

  /// Fetches the movie credits for an actor.
  Future<ActorCredits> getActorCredits(int actorId);

  /// Fetches the profile images for an actor.
  Future<ActorImages> getActorImages(int actorId);
}
