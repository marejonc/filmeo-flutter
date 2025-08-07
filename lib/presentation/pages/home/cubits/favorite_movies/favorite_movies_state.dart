import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';

sealed class FavoriteMoviesState extends CategorySearchTypeState {
  const FavoriteMoviesState();
}

final class FavoriteMoviesInitialState extends FavoriteMoviesState implements CategorySearchTypeInitialState {}

final class FavoriteMoviesLoadingState extends FavoriteMoviesState implements CategorySearchTypeLoadingState {}

final class FavoriteMoviesLoadedState extends FavoriteMoviesState implements CategorySearchTypeLoadedState {
  const FavoriteMoviesLoadedState({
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

  FavoriteMoviesLoadedState copyWith({
    List<Movie>? movies,
    int? currentPage,
    int? totalPages,
    int? totalResults,
    bool? isLoadingMore,
  }) {
    return FavoriteMoviesLoadedState(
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

final class FavoriteMoviesErrorState extends FavoriteMoviesState implements CategorySearchTypeErrorState {
  const FavoriteMoviesErrorState(this.message);
  @override
  final String message;

  @override
  List<Object?> get props => [message];
}
