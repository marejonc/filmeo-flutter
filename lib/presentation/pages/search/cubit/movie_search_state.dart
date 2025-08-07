import 'package:equatable/equatable.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';

sealed class MovieSearchState extends Equatable {
  const MovieSearchState();

  @override
  List<Object?> get props => [];
}

final class MovieSearchInitialState extends MovieSearchState {}

final class MovieSearchLoadingState extends MovieSearchState {}

final class MovieSearchLoadedState extends MovieSearchState {
  const MovieSearchLoadedState({
    required this.movies,
    required this.query,
    required this.currentPage,
    required this.totalPages,
    required this.totalResults,
    this.isLoadingMore = false,
  });
  final List<Movie> movies;
  final String query;
  final int currentPage;
  final int totalPages;
  final int totalResults;
  final bool isLoadingMore;

  bool get hasNextPage => currentPage < totalPages;
  bool get canLoadMore => hasNextPage && !isLoadingMore;

  MovieSearchLoadedState copyWith({
    List<Movie>? movies,
    String? query,
    int? currentPage,
    int? totalPages,
    int? totalResults,
    bool? isLoadingMore,
  }) {
    return MovieSearchLoadedState(
      movies: movies ?? this.movies,
      query: query ?? this.query,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalResults: totalResults ?? this.totalResults,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [movies, query, currentPage, totalPages, totalResults, isLoadingMore];
}

final class MovieSearchErrorState extends MovieSearchState {
  const MovieSearchErrorState(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

final class MovieSearchEmptyState extends MovieSearchState {
  const MovieSearchEmptyState(this.query);
  final String query;

  @override
  List<Object?> get props => [query];
}
