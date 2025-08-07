import 'package:filmeo/domain/use_cases/rating/add_movie_rating.dart';
import 'package:filmeo/presentation/widgets/movie_details/vote_dialog/cubit/vote_dialog_action.dart';
import 'package:filmeo/presentation/widgets/movie_details/vote_dialog/cubit/vote_dialog_state.dart';
import 'package:flutter/foundation.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class VoteDialogCubit extends ActionCubit<VoteDialogState, VoteDialogAction> {
  VoteDialogCubit(this._addMovieRating) : super(const VoteDialogState());

  final AddMovieRating _addMovieRating;

  void initialize({
    required int movieId,
    required double userRating,
    required bool hasExistingRating,
  }) {
    emit(
      VoteDialogState(
        movieId: movieId,
        userRating: userRating,
        initialUserRating: userRating,
        hasExistingRating: hasExistingRating,
      ),
    );
  }

  void toggleRatingMode() {
    emit(
      state.copyWith(
        isRating: !state.isRating,
      ),
    );
  }

  void updateRating(double rating) {
    emit(
      state.copyWith(
        userRating: rating,
      ),
    );
  }

  Future<void> saveRating() async {
    try {
      await _addMovieRating(
        movieId: state.movieId,
        rating: state.userRating,
      );

      emit(
        state.copyWith(
          isRating: false,
          initialUserRating: state.userRating,
          hasExistingRating: true, // After saving, user now has a rating
        ),
      );

      dispatch(VoteDialogActionVoted(state.userRating));
    } catch (e) {
      debugPrint('Failed to save movie rating: $e');
    }
  }
}
