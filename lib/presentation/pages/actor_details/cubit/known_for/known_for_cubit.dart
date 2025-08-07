import 'package:filmeo/domain/use_cases/actors/get_actor_credits.dart';
import 'package:filmeo/presentation/pages/actor_details/cubit/known_for/known_for_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class KnownForCubit extends Cubit<KnownForState> {
  KnownForCubit(this._getActorCredits) : super(KnownForInitialState());

  final GetActorCredits _getActorCredits;

  Future<void> fetchKnownForMovies(int actorId) async {
    emit(KnownForLoadingState());
    try {
      final knownForMoviesResult = await _getActorCredits(actorId);

      emit(
        KnownForLoadedState(
          movies: knownForMoviesResult.cast,
        ),
      );
    } catch (e) {
      emit(KnownForErrorState(e.toString()));
    }
  }
}
