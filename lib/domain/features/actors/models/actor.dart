class Actor {
  const Actor({
    required this.id,
    required this.name,
    required this.biography,
    required this.birthday,
    required this.gender,
    required this.knownForDepartment,
    required this.placeOfBirth,
    required this.popularity,
    required this.alsoKnownAs,
    required this.adult,
    required this.imdbId,
    this.deathday,
    this.homepage,
    this.profilePath,
  });

  final int id;
  final String name;
  final String biography;
  final String birthday;
  final String? deathday;
  final int gender;
  final String? homepage;
  final String knownForDepartment;
  final String placeOfBirth;
  final double popularity;
  final List<String> alsoKnownAs;
  final bool adult;
  final String imdbId;
  final String? profilePath;
}
