import 'package:filmeo/data/movies/dtos/movie_dto.dart';
import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:json_annotation/json_annotation.dart';

part 'similar_movies_response_dto.g.dart';

@JsonSerializable()
class SimilarMoviesResponseDto {
  SimilarMoviesResponseDto({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory SimilarMoviesResponseDto.fromJson(Map<String, dynamic> json) => _$SimilarMoviesResponseDtoFromJson(json);

  final int page;
  final List<MovieDto> results;
  @JsonKey(name: 'total_pages')
  final int totalPages;
  @JsonKey(name: 'total_results')
  final int totalResults;

  Map<String, dynamic> toJson() => _$SimilarMoviesResponseDtoToJson(this);

  PaginatedMoviesResult toDomain() {
    return PaginatedMoviesResult(
      movies: results.map((dto) => dto.toDomain()).toList(),
      currentPage: page,
      totalPages: totalPages,
      totalResults: totalResults,
    );
  }
}
