import 'package:filmeo/domain/features/actors/actors_repository.dart';
import 'package:filmeo/domain/features/actors/models/actor.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetActorDetails {
  GetActorDetails(this._actorsRepository);

  final ActorsRepository _actorsRepository;

  /// Fetches detailed information about an actor by their ID.
  /// This Use Case delegates the fetching operation directly to the repository.
  Future<Actor> call(int actorId) async {
    return _actorsRepository.getActorDetails(actorId);
  }
}
