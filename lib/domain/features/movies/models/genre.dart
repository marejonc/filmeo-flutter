enum Genre {
  action(28),
  adventure(12),
  animation(16),
  comedy(35),
  crime(80),
  documentary(99),
  drama(18),
  family(10751),
  fantasy(14),
  history(36),
  horror(27),
  music(10402),
  mystery(9648),
  romance(10749),
  scienceFiction(878),
  tvMovie(10770),
  thriller(53),
  war(10752),
  western(37);

  const Genre(this.id);

  final int id;

  /// Returns a Genre by its ID, or null if not found
  static Genre? fromId(int id) {
    for (final genre in Genre.values) {
      if (genre.id == id) return genre;
    }
    return null;
  }

  /// Returns a Genre by its name, or null if not found
  static Genre? fromName(String name) {
    for (final genre in Genre.values) {
      if (genre.name.toLowerCase() == name.toLowerCase()) return genre;
    }
    return null;
  }

  /// Returns all genre IDs as a list
  static List<int> get allIds => Genre.values.map((genre) => genre.id).toList();

  /// Returns all genre names as a list
  static List<String> get allNames => Genre.values.map((genre) => genre.name).toList();
}
