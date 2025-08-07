import 'package:filmeo/domain/features/actors/actors_repository.dart';
import 'package:filmeo/domain/features/actors/models/actor_credits.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetActorCredits {
  GetActorCredits(this._actorsRepository);

  final ActorsRepository _actorsRepository;

  /// Fetches the movie credits for an actor.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<ActorCredits> call(int actorId) async {
    return _actorsRepository.getActorCredits(actorId);
  }
}
