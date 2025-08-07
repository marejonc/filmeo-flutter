import 'package:filmeo/domain/features/movies/models/movie.dart';

class PaginatedMoviesResult {
  const PaginatedMoviesResult({
    required this.movies,
    required this.currentPage,
    required this.totalPages,
    required this.totalResults,
  });

  final List<Movie> movies;
  final int currentPage;
  final int totalPages;
  final int totalResults;

  bool get hasNextPage => currentPage < totalPages;
  bool get hasPreviousPage => currentPage > 1;
  bool get isFirstPage => currentPage == 1;
  bool get isLastPage => currentPage == totalPages;
}
