import 'package:filmeo/domain/use_cases/actors/get_actor_credits.dart';
import 'package:filmeo/domain/use_cases/actors/get_actor_details.dart';
import 'package:filmeo/domain/use_cases/actors/get_actor_photos.dart';
import 'package:filmeo/presentation/pages/actor_details/cubit/actor_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ActorDetailsCubit extends Cubit<ActorDetailsState> {
  ActorDetailsCubit(
    this._getActorDetails,
    this._getActorCredits,
    this._getActorImages,
  ) : super(const ActorDetailsInitialState());

  final GetActorDetails _getActorDetails;
  final GetActorCredits _getActorCredits;
  final GetActorImages _getActorImages;

  Future<void> loadActorDetails(int actorId) async {
    emit(const ActorDetailsLoadingState());

    try {
      final actor = await _getActorDetails(actorId);
      final credits = await _getActorCredits(actorId);
      final images = await _getActorImages(actorId);

      emit(
        ActorDetailsLoadedState(
          actor: actor,
          knownMovies: credits.cast.take(10).toList(),
          photoUrls: images.profiles.map((e) => e.filePath).take(10).toList(),
        ),
      );
    } catch (e) {
      emit(ActorDetailsErrorState(e.toString()));
    }
  }
}
