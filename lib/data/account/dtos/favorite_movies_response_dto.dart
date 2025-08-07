import 'package:filmeo/data/movies/dtos/movie_dto.dart';
import 'package:filmeo/domain/features/account/models/favorite_movies_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'favorite_movies_response_dto.g.dart';

@JsonSerializable()
class FavoriteMoviesResponseDto {
  FavoriteMoviesResponseDto({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });
  factory FavoriteMoviesResponseDto.fromJson(Map<String, dynamic> json) => _$FavoriteMoviesResponseDtoFromJson(json);

  final int page;
  final List<MovieDto> results;
  @JsonKey(name: 'total_pages')
  final int totalPages;
  @JsonKey(name: 'total_results')
  final int totalResults;

  Map<String, dynamic> toJson() => _$FavoriteMoviesResponseDtoToJson(this);

  FavoriteMoviesResponse toDomain() {
    return FavoriteMoviesResponse(
      page: page,
      movies: results.map((dto) => dto.toDomain()).toList(),
      totalPages: totalPages,
      totalResults: totalResults,
    );
  }
}
