import 'package:filmeo/data/movies/dtos/movie_dto.dart';
import 'package:filmeo/domain/features/account/models/watchlist_movies_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'watchlist_movies_response_dto.g.dart';

@JsonSerializable()
class WatchlistMoviesResponseDto {
  WatchlistMoviesResponseDto({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });
  factory WatchlistMoviesResponseDto.fromJson(Map<String, dynamic> json) => _$WatchlistMoviesResponseDtoFromJson(json);

  final int page;
  final List<MovieDto> results;
  @JsonKey(name: 'total_pages')
  final int totalPages;
  @JsonKey(name: 'total_results')
  final int totalResults;

  Map<String, dynamic> toJson() => _$WatchlistMoviesResponseDtoToJson(this);

  WatchlistMoviesResponse toDomain() {
    return WatchlistMoviesResponse(
      page: page,
      movies: results.map((dto) => dto.toDomain()).toList(),
      totalPages: totalPages,
      totalResults: totalResults,
    );
  }
}
