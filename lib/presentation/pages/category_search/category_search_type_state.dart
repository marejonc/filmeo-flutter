import 'package:equatable/equatable.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';

abstract class CategorySearchTypeState extends Equatable {
  const CategorySearchTypeState();

  @override
  List<Object?> get props => [];
}

abstract class CategorySearchTypeInitialState extends CategorySearchTypeState {
  const CategorySearchTypeInitialState();
}

abstract class CategorySearchTypeLoadingState extends CategorySearchTypeState {
  const CategorySearchTypeLoadingState();
}

abstract class CategorySearchTypeLoadedState extends CategorySearchTypeState {
  const CategorySearchTypeLoadedState({
    required this.movies,
    required this.currentPage,
    required this.totalPages,
    required this.totalResults,
    this.isLoadingMore = false,
  });

  final List<Movie> movies;
  final int currentPage;
  final int totalPages;
  final int totalResults;
  final bool isLoadingMore;

  bool get hasNextPage;
  bool get canLoadMore;

  @override
  List<Object?> get props => [
    movies,
    currentPage,
    totalPages,
    totalResults,
    isLoadingMore,
  ];
}

abstract class CategorySearchTypeErrorState extends CategorySearchTypeState {
  const CategorySearchTypeErrorState(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
