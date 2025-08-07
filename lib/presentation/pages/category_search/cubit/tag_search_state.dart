import 'package:filmeo/domain/features/movies/models/genre.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';

sealed class TagSearchState extends CategorySearchTypeState {
  const TagSearchState();

  @override
  List<Object?> get props => [];
}

final class TagSearchInitialState extends TagSearchState implements CategorySearchTypeInitialState {}

final class TagSearchLoadingState extends TagSearchState implements CategorySearchTypeLoadingState {}

final class TagSearchLoadedState extends TagSearchState implements CategorySearchTypeLoadedState {
  const TagSearchLoadedState({
    required this.movies,
    required this.genre,
    required this.currentPage,
    required this.totalPages,
    required this.totalResults,
    this.isLoadingMore = false,
  });

  @override
  final List<Movie> movies;
  final Genre genre;
  @override
  final int currentPage;
  @override
  final int totalPages;
  @override
  final int totalResults;
  @override
  final bool isLoadingMore;

  TagSearchLoadedState copyWith({
    List<Movie>? movies,
    Genre? genre,
    int? currentPage,
    int? totalPages,
    int? totalResults,
    bool? isLoadingMore,
  }) {
    return TagSearchLoadedState(
      movies: movies ?? this.movies,
      genre: genre ?? this.genre,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalResults: totalResults ?? this.totalResults,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [movies, genre, currentPage, totalPages, totalResults, isLoadingMore];

  @override
  bool get hasNextPage => currentPage < totalPages;

  @override
  bool get canLoadMore => hasNextPage && !isLoadingMore;
}

final class TagSearchErrorState extends TagSearchState implements CategorySearchTypeErrorState {
  const TagSearchErrorState(this.message);

  @override
  final String message;

  @override
  List<Object?> get props => [message];
}

final class TagSearchEmptyState extends TagSearchState {
  const TagSearchEmptyState(this.genre);

  final Genre genre;

  @override
  List<Object?> get props => [genre];
}
