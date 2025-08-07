class ActorImage {
  const ActorImage({
    required this.aspectRatio,
    required this.height,
    required this.width,
    required this.filePath,
    required this.voteAverage,
    required this.voteCount,
    this.iso6391,
  });

  final double aspectRatio;
  final int height;
  final int width;
  final String filePath;
  final double voteAverage;
  final int voteCount;
  final String? iso6391;
}
