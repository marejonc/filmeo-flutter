enum MovieCrewType {
  director('Directing'),
  writer('Writing'),
  none('');

  const MovieCrewType(this.departament);

  final String departament;

  static MovieCrewType fromString(String value) {
    return MovieCrewType.values.firstWhere(
      (type) => type.departament.toLowerCase() == value.toLowerCase(),
      orElse: () => MovieCrewType.none,
    );
  }
}
