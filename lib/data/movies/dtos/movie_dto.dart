import 'package:filmeo/domain/features/movies/models/movie.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_dto.g.dart';

@JsonSerializable()
class MovieDto {
  MovieDto({
    required this.id,
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });
  factory MovieDto.fromJson(Map<String, dynamic> json) => _$MovieDtoFromJson(json);

  final int id;
  final bool adult;
  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;
  @JsonKey(name: 'genre_ids')
  final List<int> genreIds;
  @JsonKey(name: 'original_language')
  final String originalLanguage;
  @JsonKey(name: 'original_title')
  final String originalTitle;
  final String overview;
  final double popularity;
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @JsonKey(name: 'release_date')
  final String releaseDate;
  final String title;
  final bool video;
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @JsonKey(name: 'vote_count')
  final int voteCount;

  Map<String, dynamic> toJson() => _$MovieDtoToJson(this);

  Movie toDomain() {
    return Movie(
      id: id,
      title: title,
      overview: overview,
      releaseDate: releaseDate,
      posterPath: posterPath != null ? 'https://image.tmdb.org/t/p/w500$posterPath' : null,
      backdropPath: backdropPath != null ? 'https://image.tmdb.org/t/p/w500$backdropPath' : null,
      voteAverage: voteAverage,
      voteCount: voteCount,
      popularity: popularity,
      originalTitle: originalTitle,
      originalLanguage: originalLanguage,
      genreIds: genreIds,
      adult: adult,
      video: video,
    );
  }
}
