import 'package:equatable/equatable.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_credits.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:filmeo/domain/features/movies/models/movie.dart';

abstract class MovieDetailsState extends Equatable {
  const MovieDetailsState();

  @override
  List<Object?> get props => [];
}

class MovieDetailsInitialState extends MovieDetailsState {
  const MovieDetailsInitialState();
}

class MovieDetailsLoadingState extends MovieDetailsState {
  const MovieDetailsLoadingState();
}

class MovieDetailsLoadedState extends MovieDetailsState {
  const MovieDetailsLoadedState({
    required this.movieDetails,
    required this.movieCredits,
    required this.similarMovies,
    this.isFavorite = false,
    this.isInWatchlist = false,
    this.userRating = 0.0,
    this.isRating = false,
  });

  final MovieDetails movieDetails;
  final MovieCredits movieCredits;
  final List<Movie> similarMovies;
  final bool isFavorite;
  final bool isInWatchlist;
  final double userRating;
  final bool isRating;

  bool get hasUserRating => userRating != 0.0;

  MovieDetailsLoadedState copyWith({
    MovieDetails? movieDetails,
    MovieCredits? movieCredits,
    List<Movie>? similarMovies,
    bool? isFavorite,
    bool? isInWatchlist,
    double? userRating,
    bool? isRating,
  }) {
    return MovieDetailsLoadedState(
      movieDetails: movieDetails ?? this.movieDetails,
      movieCredits: movieCredits ?? this.movieCredits,
      similarMovies: similarMovies ?? this.similarMovies,
      isFavorite: isFavorite ?? this.isFavorite,
      isInWatchlist: isInWatchlist ?? this.isInWatchlist,
      userRating: userRating ?? this.userRating,
      isRating: isRating ?? this.isRating,
    );
  }

  @override
  List<Object?> get props => [
    movieDetails,
    movieCredits,
    similarMovies,
    isFavorite,
    isInWatchlist,
    userRating,
    isRating,
  ];
}

class MovieDetailsErrorState extends MovieDetailsState {
  const MovieDetailsErrorState(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
