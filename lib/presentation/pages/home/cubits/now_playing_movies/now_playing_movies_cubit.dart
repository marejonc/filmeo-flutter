import 'package:filmeo/domain/use_cases/movies/get_now_playing_movies.dart';
import 'package:filmeo/presentation/pages/home/cubits/now_playing_movies/now_playing_movies_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class NowPlayingMoviesCubit extends Cubit<NowPlayingMoviesState> {
  NowPlayingMoviesCubit(this._getNowPlayingMovies) : super(NowPlayingMoviesInitialState());

  final GetNowPlayingMovies _getNowPlayingMovies;

  Future<void> fetchNowPlayingMovies({
    int page = 1,
    String? region,
  }) async {
    emit(NowPlayingMoviesLoadingState());
    try {
      final nowPlayingMoviesResult = await _getNowPlayingMovies(
        page: page,
        region: region,
      );

      emit(
        NowPlayingMoviesLoadedState(
          movies: nowPlayingMoviesResult.movies,
          currentPage: nowPlayingMoviesResult.currentPage,
          totalPages: nowPlayingMoviesResult.totalPages,
          totalResults: nowPlayingMoviesResult.totalResults,
        ),
      );
    } catch (e) {
      emit(NowPlayingMoviesErrorState(e.toString()));
    }
  }

  Future<void> loadMoreNowPlayingMovies({
    String? region,
  }) async {
    final currentState = state;
    if (currentState is! NowPlayingMoviesLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final nowPlayingMoviesResult = await _getNowPlayingMovies(
        page: nextPage,
        region: region,
      );

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...nowPlayingMoviesResult.movies];

      emit(
        NowPlayingMoviesLoadedState(
          movies: allMovies,
          currentPage: nowPlayingMoviesResult.currentPage,
          totalPages: nowPlayingMoviesResult.totalPages,
          totalResults: nowPlayingMoviesResult.totalResults,
        ),
      );
    } catch (e) {
      // Revert to previous state without loading more flag
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  void refresh({
    String? region,
  }) {
    fetchNowPlayingMovies(region: region);
  }
}
