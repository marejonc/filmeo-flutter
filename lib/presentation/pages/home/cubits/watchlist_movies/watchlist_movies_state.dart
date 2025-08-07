import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';

sealed class WatchlistMoviesState extends CategorySearchTypeState {
  const WatchlistMoviesState();
}

final class WatchlistMoviesInitialState extends WatchlistMoviesState implements CategorySearchTypeInitialState {}

final class WatchlistMoviesLoadingState extends WatchlistMoviesState implements CategorySearchTypeLoadingState {}

final class WatchlistMoviesLoadedState extends WatchlistMoviesState implements CategorySearchTypeLoadedState {
  const WatchlistMoviesLoadedState({
    required this.movies,
    required this.currentPage,
    required this.totalPages,
    required this.totalResults,
    this.isLoadingMore = false,
  });

  @override
  final List<Movie> movies;
  @override
  final int currentPage;
  @override
  final int totalPages;
  @override
  final int totalResults;
  @override
  final bool isLoadingMore;

  @override
  bool get hasNextPage => currentPage < totalPages;
  @override
  bool get canLoadMore => hasNextPage && !isLoadingMore;

  WatchlistMoviesLoadedState copyWith({
    List<Movie>? movies,
    int? currentPage,
    int? totalPages,
    int? totalResults,
    bool? isLoadingMore,
  }) {
    return WatchlistMoviesLoadedState(
      movies: movies ?? this.movies,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalResults: totalResults ?? this.totalResults,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [movies, currentPage, totalPages, totalResults, isLoadingMore];
}

final class WatchlistMoviesErrorState extends WatchlistMoviesState implements CategorySearchTypeErrorState {
  const WatchlistMoviesErrorState(this.message);
  @override
  final String message;

  @override
  List<Object?> get props => [message];
}
