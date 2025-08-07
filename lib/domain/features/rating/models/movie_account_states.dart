class MovieAccountStates {
  const MovieAccountStates({
    required this.id,
    required this.isFavorite,
    required this.isInWatchlist,
    required this.userRating,
  });

  final int id;
  final bool isFavorite;
  final bool isInWatchlist;
  final double userRating;
}
