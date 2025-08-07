import 'package:filmeo/domain/use_cases/movies/get_upcoming_movies.dart';
import 'package:filmeo/presentation/pages/home/cubits/upcoming_movies/upcoming_movies_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpcomingMoviesCubit extends Cubit<UpcomingMoviesState> {
  UpcomingMoviesCubit(this._getUpcomingMovies) : super(UpcomingMoviesInitialState());

  final GetUpcomingMovies _getUpcomingMovies;

  Future<void> fetchUpcomingMovies({
    int page = 1,
    String? region,
  }) async {
    emit(UpcomingMoviesLoadingState());
    try {
      final upcomingMoviesResult = await _getUpcomingMovies(
        page: page,
        region: region,
      );

      emit(
        UpcomingMoviesLoadedState(
          movies: upcomingMoviesResult.movies,
          currentPage: upcomingMoviesResult.currentPage,
          totalPages: upcomingMoviesResult.totalPages,
          totalResults: upcomingMoviesResult.totalResults,
        ),
      );
    } catch (e) {
      emit(UpcomingMoviesErrorState(e.toString()));
    }
  }

  Future<void> loadMoreUpcomingMovies({
    String? region,
  }) async {
    final currentState = state;
    if (currentState is! UpcomingMoviesLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final upcomingMoviesResult = await _getUpcomingMovies(
        page: nextPage,
        region: region,
      );

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...upcomingMoviesResult.movies];

      emit(
        UpcomingMoviesLoadedState(
          movies: allMovies,
          currentPage: upcomingMoviesResult.currentPage,
          totalPages: upcomingMoviesResult.totalPages,
          totalResults: upcomingMoviesResult.totalResults,
        ),
      );
    } catch (e) {
      // Revert to previous state without loading more flag
      emit(currentState.copyWith(isLoadingMore: false));
    }
  }

  Future<void> refresh() async {
    emit(UpcomingMoviesLoadingState());
    await fetchUpcomingMovies();
  }
}
