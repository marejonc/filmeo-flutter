import 'package:filmeo/domain/use_cases/movie_details/get_movie_credits.dart';
import 'package:filmeo/domain/use_cases/movie_details/get_movie_details.dart';
import 'package:filmeo/domain/use_cases/movie_details/get_similar_movies.dart';
import 'package:filmeo/domain/use_cases/rating/get_movie_account_states.dart';
import 'package:filmeo/domain/use_cases/rating/toggle_favorite.dart';
import 'package:filmeo/domain/use_cases/rating/toggle_watchlist.dart';
import 'package:filmeo/presentation/pages/movie_details/cubit/movie_details_action.dart';
import 'package:filmeo/presentation/pages/movie_details/cubit/movie_details_state.dart';
import 'package:flutter/foundation.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class MovieDetailsCubit extends ActionCubit<MovieDetailsState, MovieDetailsAction> {
  MovieDetailsCubit(
    this._getMovieDetails,
    this._getMovieCredits,
    this._getSimilarMovies,
    this._getMovieAccountStates,
    this._toggleFavorite,
    this._toggleWatchlist,
  ) : super(const MovieDetailsInitialState());

  final GetMovieDetails _getMovieDetails;
  final GetMovieCredits _getMovieCredits;
  final GetSimilarMovies _getSimilarMovies;
  final GetMovieAccountStates _getMovieAccountStates;
  final ToggleFavorite _toggleFavorite;
  final ToggleWatchlist _toggleWatchlist;

  Future<void> loadMovieDetails(int movieId) async {
    emit(const MovieDetailsLoadingState());

    try {
      // Fetch movie details, credits, similar movies, and account states in parallel
      final movieDetails = await _getMovieDetails(movieId);
      final movieCredits = await _getMovieCredits(movieId);
      final similarMoviesResult = await _getSimilarMovies(movieId);
      final accountStates = await _getMovieAccountStates(movieId);

      emit(
        MovieDetailsLoadedState(
          movieDetails: movieDetails,
          movieCredits: movieCredits,
          similarMovies: similarMoviesResult.movies,
          isFavorite: accountStates.isFavorite,
          isInWatchlist: accountStates.isInWatchlist,
          userRating: accountStates.userRating,
        ),
      );
    } catch (e) {
      emit(MovieDetailsErrorState(e.toString()));
    }
  }

  Future<void> reloadRating(double rating) async {
    try {
      final currentState = state;

      if (currentState is MovieDetailsLoadedState) {
        emit(
          currentState.copyWith(
            userRating: rating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Failed to reload account states: $e');
    }
  }

  Future<void> toggleFavorite() async {
    final currentState = state;
    if (currentState is! MovieDetailsLoadedState) return;

    final newFavoriteStatus = !currentState.isFavorite;

    try {
      await _toggleFavorite(
        movieId: currentState.movieDetails.id,
        isFavorite: newFavoriteStatus,
      );

      emit(
        currentState.copyWith(
          isFavorite: newFavoriteStatus,
        ),
      );

      dispatch(
        MovieDetailsActionFavorite.fromBool(
          isFavorite: newFavoriteStatus,
        ),
      );
    } catch (e) {
      debugPrint('Failed to toggle favorite: $e');
    }
  }

  Future<void> toggleWatchlist() async {
    final currentState = state;
    if (currentState is! MovieDetailsLoadedState) return;

    final newWatchlistStatus = !currentState.isInWatchlist;

    try {
      await _toggleWatchlist(
        movieId: currentState.movieDetails.id,
        isInWatchlist: newWatchlistStatus,
      );

      emit(
        currentState.copyWith(
          isInWatchlist: newWatchlistStatus,
        ),
      );

      dispatch(
        MovieDetailsActionWatchlist.fromBool(
          isInWatchlist: newWatchlistStatus,
        ),
      );
    } catch (e) {
      debugPrint('Failed to toggle watchlist: $e');
    }
  }
}
