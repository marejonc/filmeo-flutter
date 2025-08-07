import 'package:filmeo/domain/use_cases/movies/get_popular_movies.dart';
import 'package:filmeo/presentation/pages/home/cubits/popular_movies/popular_movies_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class PopularMoviesCubit extends Cubit<PopularMoviesState> {
  PopularMoviesCubit(this._getPopularMovies) : super(PopularMoviesInitialState());

  final GetPopularMovies _getPopularMovies;

  Future<void> fetchPopularMovies({
    int page = 1,
    String? region,
  }) async {
    emit(PopularMoviesLoadingState());
    try {
      final popularMoviesResult = await _getPopularMovies(
        page: page,
        region: region,
      );

      emit(
        PopularMoviesLoadedState(
          movies: popularMoviesResult.movies,
          currentPage: popularMoviesResult.currentPage,
          totalPages: popularMoviesResult.totalPages,
          totalResults: popularMoviesResult.totalResults,
        ),
      );
    } catch (e) {
      emit(PopularMoviesErrorState(e.toString()));
    }
  }

  Future<void> loadMorePopularMovies({
    String? region,
  }) async {
    final currentState = state;
    if (currentState is! PopularMoviesLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final popularMoviesResult = await _getPopularMovies(
        page: nextPage,
        region: region,
      );

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...popularMoviesResult.movies];

      emit(
        PopularMoviesLoadedState(
          movies: allMovies,
          currentPage: popularMoviesResult.currentPage,
          totalPages: popularMoviesResult.totalPages,
          totalResults: popularMoviesResult.totalResults,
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
    fetchPopularMovies(region: region);
  }
}
