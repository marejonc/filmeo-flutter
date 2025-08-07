import 'package:filmeo/domain/features/actors/actors_repository.dart';
import 'package:filmeo/domain/features/actors/models/actor_images.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetActorImages {
  GetActorImages(this._actorsRepository);

  final ActorsRepository _actorsRepository;

  /// Fetches the profile images for an actor.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<ActorImages> call(int actorId) async {
    return _actorsRepository.getActorImages(actorId);
  }
}
