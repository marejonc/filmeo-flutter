import 'package:filmeo/domain/features/movies/models/genre.dart';
import 'package:filmeo/domain/use_cases/movies/get_movies_by_genre.dart';
import 'package:filmeo/presentation/pages/category_search/cubit/tag_search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class TagSearchCubit extends Cubit<TagSearchState> {
  TagSearchCubit(this._getMoviesByGenre) : super(TagSearchInitialState());

  final GetMoviesByGenre _getMoviesByGenre;

  Future<void> searchMoviesByGenre({
    required Genre genre,
    int page = 1,
  }) async {
    try {
      final paginatedMoviesResult = await _getMoviesByGenre(
        genreId: genre.id,
        page: page,
      );

      final movies = paginatedMoviesResult.movies;

      if (movies.isEmpty) {
        emit(TagSearchEmptyState(genre));
      } else {
        emit(
          TagSearchLoadedState(
            movies: movies,
            genre: genre,
            currentPage: paginatedMoviesResult.currentPage,
            totalPages: paginatedMoviesResult.totalPages,
            totalResults: paginatedMoviesResult.totalResults,
          ),
        );
      }
    } catch (e) {
      emit(TagSearchErrorState(e.toString()));
    }
  }

  Future<void> loadMoreResults() async {
    final currentState = state;
    if (currentState is! TagSearchLoadedState || !currentState.canLoadMore) {
      return;
    }

    // Set loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final paginatedMoviesResult = await _getMoviesByGenre(
        genreId: currentState.genre.id,
        page: nextPage,
      );

      // Combine existing movies with new ones
      final allMovies = [...currentState.movies, ...paginatedMoviesResult.movies];

      emit(
        TagSearchLoadedState(
          movies: allMovies,
          genre: currentState.genre,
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
}
