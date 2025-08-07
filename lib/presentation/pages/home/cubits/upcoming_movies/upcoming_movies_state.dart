import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';

sealed class UpcomingMoviesState extends CategorySearchTypeState {
  const UpcomingMoviesState();
}

final class UpcomingMoviesInitialState extends UpcomingMoviesState implements CategorySearchTypeInitialState {}

final class UpcomingMoviesLoadingState extends UpcomingMoviesState implements CategorySearchTypeLoadingState {}

final class UpcomingMoviesLoadedState extends UpcomingMoviesState implements CategorySearchTypeLoadedState {
  const UpcomingMoviesLoadedState({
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

  UpcomingMoviesLoadedState copyWith({
    List<Movie>? movies,
    int? currentPage,
    int? totalPages,
    int? totalResults,
    bool? isLoadingMore,
  }) {
    return UpcomingMoviesLoadedState(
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

final class UpcomingMoviesErrorState extends UpcomingMoviesState implements CategorySearchTypeErrorState {
  const UpcomingMoviesErrorState(this.message);
  @override
  final String message;

  @override
  List<Object?> get props => [message];
}
