import 'package:filmeo/domain/use_cases/account/get_watchlist.dart';
import 'package:filmeo/presentation/pages/home/cubits/watchlist_movies/watchlist_movies_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class WatchlistMoviesCubit extends Cubit<WatchlistMoviesState> {
  WatchlistMoviesCubit(this._getWatchlist) : super(WatchlistMoviesInitialState());

  final GetWatchlist _getWatchlist;

  Future<void> fetchWatchlistMovies({
    int page = 1,
  }) async {
    emit(WatchlistMoviesLoadingState());
    try {
      final watchlistMoviesResponse = await _getWatchlist(
        page: page,
      );

      emit(
        WatchlistMoviesLoadedState(
          movies: watchlistMoviesResponse.movies,
          currentPage: watchlistMoviesResponse.page,
          totalPages: watchlistMoviesResponse.totalPages,
          totalResults: watchlistMoviesResponse.totalResults,
        ),
      );
    } catch (e) {
      emit(WatchlistMoviesErrorState(e.toString()));
    }
  }

  Future<void> loadMoreWatchlistMovies() async {
    final currentState = state;
    if (currentState is! WatchlistMoviesLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final watchlistMoviesResponse = await _getWatchlist(
        page: nextPage,
      );

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...watchlistMoviesResponse.movies];

      emit(
        WatchlistMoviesLoadedState(
          movies: allMovies,
          currentPage: watchlistMoviesResponse.page,
          totalPages: watchlistMoviesResponse.totalPages,
          totalResults: watchlistMoviesResponse.totalResults,
        ),
      );
    } catch (e) {
      // Revert to previous state without loading more flag
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  void refresh() {
    fetchWatchlistMovies();
  }
}
