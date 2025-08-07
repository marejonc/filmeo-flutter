import 'package:filmeo/data/movie_details/dtos/collection_dto.dart';
import 'package:filmeo/data/movie_details/dtos/genre_dto.dart';
import 'package:filmeo/data/movie_details/dtos/production_company_dto.dart';
import 'package:filmeo/data/movie_details/dtos/production_country_dto.dart';
import 'package:filmeo/data/movie_details/dtos/spoken_language_dto.dart';
import 'package:filmeo/domain/features/movie_details/models/movie_details.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_details_dto.g.dart';

@JsonSerializable()
class MovieDetailsDto {
  MovieDetailsDto({
    required this.adult,
    required this.backdropPath,
    required this.belongsToCollection,
    required this.budget,
    required this.genres,
    required this.homepage,
    required this.id,
    required this.imdbId,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.productionCompanies,
    required this.productionCountries,
    required this.releaseDate,
    required this.revenue,
    required this.runtime,
    required this.spokenLanguages,
    required this.status,
    required this.tagline,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory MovieDetailsDto.fromJson(Map<String, dynamic> json) => _$MovieDetailsDtoFromJson(json);

  final bool adult;
  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;
  @JsonKey(name: 'belongs_to_collection')
  final CollectionDto? belongsToCollection;
  final int budget;
  final List<GenreDto> genres;
  final String? homepage;
  final int id;
  @JsonKey(name: 'imdb_id')
  final String? imdbId;
  @JsonKey(name: 'original_language')
  final String originalLanguage;
  @JsonKey(name: 'original_title')
  final String originalTitle;
  final String overview;
  final double popularity;
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @JsonKey(name: 'production_companies')
  final List<ProductionCompanyDto> productionCompanies;
  @JsonKey(name: 'production_countries')
  final List<ProductionCountryDto> productionCountries;
  @JsonKey(name: 'release_date')
  final String releaseDate;
  final int revenue;
  final int? runtime;
  @JsonKey(name: 'spoken_languages')
  final List<SpokenLanguageDto> spokenLanguages;
  final String status;
  final String? tagline;
  final String title;
  final bool video;
  @JsonKey(name: 'vote_average')
  final double voteAverage;
  @JsonKey(name: 'vote_count')
  final int voteCount;

  Map<String, dynamic> toJson() => _$MovieDetailsDtoToJson(this);

  MovieDetails toDomain() {
    return MovieDetails(
      adult: adult,
      backdropPath: backdropPath != null ? 'https://image.tmdb.org/t/p/w500$backdropPath' : null,
      belongsToCollection: belongsToCollection?.toDomain(),
      budget: budget,
      genres: genres.map((genre) => genre.toDomain()).toList(),
      homepage: homepage,
      id: id,
      imdbId: imdbId,
      originalLanguage: originalLanguage,
      originalTitle: originalTitle,
      overview: overview,
      popularity: popularity,
      posterPath: posterPath != null ? 'https://image.tmdb.org/t/p/w500$posterPath' : null,
      productionCompanies: productionCompanies.map((company) => company.toDomain()).toList(),
      productionCountries: productionCountries.map((country) => country.toDomain()).toList(),
      releaseDate: releaseDate,
      revenue: revenue,
      runtime: runtime,
      spokenLanguages: spokenLanguages.map((language) => language.toDomain()).toList(),
      status: status,
      tagline: tagline,
      title: title,
      video: video,
      voteAverage: voteAverage,
      voteCount: voteCount,
    );
  }
}
