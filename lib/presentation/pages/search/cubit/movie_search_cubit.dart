import 'package:filmeo/domain/use_cases/movies/search_movies.dart';
import 'package:filmeo/presentation/pages/search/cubit/movie_search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class MovieSearchCubit extends Cubit<MovieSearchState> {
  MovieSearchCubit(this._searchMovies) : super(MovieSearchInitialState());

  final SearchMovies _searchMovies;
  String? _lastQuery;

  Future<void> searchMovies({
    required String query,
    bool includeAdult = false,
    int page = 1,
  }) async {
    if (query.trim().isEmpty) {
      emit(MovieSearchInitialState());
      return;
    }

    // If this is a new search (different query), reset to first page
    if (_lastQuery != query) {
      _lastQuery = query;
      emit(MovieSearchLoadingState());
    }

    try {
      final paginatedMoviesResult = await _searchMovies(
        query: query,
        includeAdult: includeAdult,
        page: page,
      );

      final movies = paginatedMoviesResult.movies;

      if (movies.isEmpty) {
        emit(MovieSearchEmptyState(query));
      } else {
        emit(
          MovieSearchLoadedState(
            movies: movies,
            query: query,
            currentPage: paginatedMoviesResult.currentPage,
            totalPages: paginatedMoviesResult.totalPages,
            totalResults: paginatedMoviesResult.totalResults,
          ),
        );
      }
    } catch (e) {
      emit(MovieSearchErrorState(e.toString()));
    }
  }

  Future<void> loadMoreResults() async {
    final currentState = state;
    if (currentState is! MovieSearchLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final paginatedMoviesResult = await _searchMovies(
        query: currentState.query,
        page: nextPage,
      );

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...paginatedMoviesResult.movies];

      emit(
        MovieSearchLoadedState(
          movies: allMovies,
          query: currentState.query,
          currentPage: paginatedMoviesResult.currentPage,
          totalPages: paginatedMoviesResult.totalPages,
          totalResults: paginatedMoviesResult.totalResults,
        ),
      );
    } catch (e) {
      // Revert to previous state without loading more flag
      emit(currentState.copyWith(isLoadingMore: false));
      // You might want to show an error message here
    }
  }

  void clearSearch() {
    _lastQuery = null;
    emit(MovieSearchInitialState());
  }
}
