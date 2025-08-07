import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';

sealed class NowPlayingMoviesState extends CategorySearchTypeState {
  const NowPlayingMoviesState();
}

final class NowPlayingMoviesInitialState extends NowPlayingMoviesState implements CategorySearchTypeInitialState {}

final class NowPlayingMoviesLoadingState extends NowPlayingMoviesState implements CategorySearchTypeLoadingState {}

final class NowPlayingMoviesLoadedState extends NowPlayingMoviesState implements CategorySearchTypeLoadedState {
  const NowPlayingMoviesLoadedState({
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

  NowPlayingMoviesLoadedState copyWith({
    List<Movie>? movies,
    int? currentPage,
    int? totalPages,
    int? totalResults,
    bool? isLoadingMore,
  }) {
    return NowPlayingMoviesLoadedState(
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

final class NowPlayingMoviesErrorState extends NowPlayingMoviesState implements CategorySearchTypeErrorState {
  const NowPlayingMoviesErrorState(this.message);
  @override
  final String message;

  @override
  List<Object?> get props => [message];
}
