class Movie {
  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.releaseDate,
    required this.posterPath,
    required this.backdropPath,
    required this.voteAverage,
    required this.voteCount,
    required this.popularity,
    required this.originalTitle,
    required this.originalLanguage,
    required this.genreIds,
    required this.adult,
    required this.video,
  });

  final int id;
  final String title;
  final String overview;
  final String releaseDate;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final int voteCount;
  final double popularity;
  final String originalTitle;
  final String originalLanguage;
  final List<int> genreIds;
  final bool adult;
  final bool video;
}
