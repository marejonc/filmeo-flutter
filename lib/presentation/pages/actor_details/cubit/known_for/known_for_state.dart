import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:filmeo/presentation/pages/category_search/category_search_type_state.dart';

sealed class KnownForState extends CategorySearchTypeState {
  const KnownForState();
}

final class KnownForInitialState extends KnownForState implements CategorySearchTypeInitialState {}

final class KnownForLoadingState extends KnownForState implements CategorySearchTypeLoadingState {}

final class KnownForLoadedState extends KnownForState implements CategorySearchTypeLoadedState {
  const KnownForLoadedState({
    required this.movies,
  });

  @override
  final List<Movie> movies;
  @override
  int get currentPage => 1;
  @override
  int get totalPages => 1;
  @override
  int get totalResults => movies.length;
  @override
  bool get isLoadingMore => false;

  @override
  bool get hasNextPage => false;
  @override
  bool get canLoadMore => false;

  KnownForLoadedState copyWith({
    List<Movie>? movies,
  }) {
    return KnownForLoadedState(
      movies: movies ?? this.movies,
    );
  }

  @override
  List<Object?> get props => [movies];
}

final class KnownForErrorState extends KnownForState implements CategorySearchTypeErrorState {
  const KnownForErrorState(this.message);

  @override
  final String message;

  @override
  List<Object?> get props => [message];
}
