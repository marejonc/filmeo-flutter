import 'package:filmeo/data/movies/dtos/movie_dto.dart';
import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:json_annotation/json_annotation.dart';

part 'top_rated_movies_response_dto.g.dart';

@JsonSerializable()
class TopRatedMoviesResponseDto {
  TopRatedMoviesResponseDto({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });
  factory TopRatedMoviesResponseDto.fromJson(Map<String, dynamic> json) => _$TopRatedMoviesResponseDtoFromJson(json);

  final int page;
  final List<MovieDto> results;
  @JsonKey(name: 'total_pages')
  final int totalPages;
  @JsonKey(name: 'total_results')
  final int totalResults;

  Map<String, dynamic> toJson() => _$TopRatedMoviesResponseDtoToJson(this);

  PaginatedMoviesResult toDomain() {
    return PaginatedMoviesResult(
      movies: results.map((dto) => dto.toDomain()).toList(),
      currentPage: page,
      totalPages: totalPages,
      totalResults: totalResults,
    );
  }
}
