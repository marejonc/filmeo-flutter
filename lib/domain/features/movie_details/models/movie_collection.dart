class MovieCollection {
  const MovieCollection({
    required this.id,
    required this.name,
    required this.posterPath,
    required this.backdropPath,
  });

  final int id;
  final String name;
  final String? posterPath;
  final String? backdropPath;
}
