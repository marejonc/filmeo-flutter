import 'package:filmeo/domain/use_cases/movies/get_top_rated_movies.dart';
import 'package:filmeo/presentation/pages/home/cubits/top_rated_movies/top_rated_movies_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class TopRatedMoviesCubit extends Cubit<TopRatedMoviesState> {
  TopRatedMoviesCubit(this._getTopRatedMovies) : super(TopRatedMoviesInitialState());

  final GetTopRatedMovies _getTopRatedMovies;

  Future<void> fetchTopRatedMovies({
    int page = 1,
    String? region,
  }) async {
    emit(TopRatedMoviesLoadingState());
    try {
      final topRatedMoviesResult = await _getTopRatedMovies(
        page: page,
        region: region,
      );

      emit(
        TopRatedMoviesLoadedState(
          movies: topRatedMoviesResult.movies,
          currentPage: topRatedMoviesResult.currentPage,
          totalPages: topRatedMoviesResult.totalPages,
          totalResults: topRatedMoviesResult.totalResults,
        ),
      );
    } catch (e) {
      emit(TopRatedMoviesErrorState(e.toString()));
    }
  }

  Future<void> loadMoreTopRatedMovies({
    String? region,
  }) async {
    final currentState = state;
    if (currentState is! TopRatedMoviesLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final topRatedMoviesResult = await _getTopRatedMovies(
        page: nextPage,
        region: region,
      );

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...topRatedMoviesResult.movies];

      emit(
        TopRatedMoviesLoadedState(
          movies: allMovies,
          currentPage: topRatedMoviesResult.currentPage,
          totalPages: topRatedMoviesResult.totalPages,
          totalResults: topRatedMoviesResult.totalResults,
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
    fetchTopRatedMovies(region: region);
  }
}
