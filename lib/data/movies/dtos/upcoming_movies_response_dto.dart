import 'package:filmeo/data/movies/dtos/movie_dto.dart';
import 'package:filmeo/domain/features/movies/models/paginated_movies_result.dart';
import 'package:json_annotation/json_annotation.dart';

part 'upcoming_movies_response_dto.g.dart';

@JsonSerializable()
class UpcomingMoviesResponseDto {
  UpcomingMoviesResponseDto({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });
  factory UpcomingMoviesResponseDto.fromJson(Map<String, dynamic> json) => _$UpcomingMoviesResponseDtoFromJson(json);

  final int page;
  final List<MovieDto> results;
  @JsonKey(name: 'total_pages')
  final int totalPages;
  @JsonKey(name: 'total_results')
  final int totalResults;

  Map<String, dynamic> toJson() => _$UpcomingMoviesResponseDtoToJson(this);

  PaginatedMoviesResult toDomain() {
    return PaginatedMoviesResult(
      movies: results.map((dto) => dto.toDomain()).toList(),
      currentPage: page,
      totalPages: totalPages,
      totalResults: totalResults,
    );
  }
}
