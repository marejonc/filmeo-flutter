enum CategorySearchType {
  popular,
  favorite,
  topRated,
  nowPlaying,
  upcoming,
  watchlist,
  knownFor,
  tags,
  none;

  const CategorySearchType();

  static CategorySearchType fromName(String name) {
    return CategorySearchType.values.firstWhere(
      (type) => type.name == name,
      orElse: () => CategorySearchType.none,
    );
  }
}
