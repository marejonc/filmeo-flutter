import 'package:filmeo/domain/use_cases/account/get_favorite_movies.dart';
import 'package:filmeo/presentation/pages/home/cubits/favorite_movies/favorite_movies_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class FavoriteMoviesCubit extends Cubit<FavoriteMoviesState> {
  FavoriteMoviesCubit(this._getFavoriteMovies) : super(FavoriteMoviesInitialState());

  final GetFavoriteMovies _getFavoriteMovies;

  Future<void> fetchFavoriteMovies({int page = 1}) async {
    emit(FavoriteMoviesLoadingState());
    try {
      final favoriteMoviesResponse = await _getFavoriteMovies(page: page);

      emit(
        FavoriteMoviesLoadedState(
          movies: favoriteMoviesResponse.movies,
          currentPage: favoriteMoviesResponse.page,
          totalPages: favoriteMoviesResponse.totalPages,
          totalResults: favoriteMoviesResponse.totalResults,
        ),
      );
    } catch (e) {
      emit(FavoriteMoviesErrorState(e.toString()));
    }
  }

  Future<void> loadMoreFavoriteMovies() async {
    final currentState = state;
    if (currentState is! FavoriteMoviesLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final favoriteMoviesResponse = await _getFavoriteMovies(page: nextPage);

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...favoriteMoviesResponse.movies];

      emit(
        FavoriteMoviesLoadedState(
          movies: allMovies,
          currentPage: favoriteMoviesResponse.page,
          totalPages: favoriteMoviesResponse.totalPages,
          totalResults: favoriteMoviesResponse.totalResults,
        ),
      );
    } catch (e) {
      // Revert to previous state without loading more flag
      emit(currentState.copyWith(isLoadingMore: false));
      // Could emit an error state or show a snackbar here
    }
  }

  void refresh() {
    fetchFavoriteMovies();
  }
}
