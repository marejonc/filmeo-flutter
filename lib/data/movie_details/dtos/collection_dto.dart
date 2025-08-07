import 'package:filmeo/domain/features/movie_details/models/movie_collection.dart';
import 'package:json_annotation/json_annotation.dart';

part 'collection_dto.g.dart';

@JsonSerializable()
class CollectionDto {
  CollectionDto({
    required this.id,
    required this.name,
    required this.posterPath,
    required this.backdropPath,
  });

  factory CollectionDto.fromJson(Map<String, dynamic> json) => _$CollectionDtoFromJson(json);

  final int id;
  final String name;
  @JsonKey(name: 'poster_path')
  final String? posterPath;
  @JsonKey(name: 'backdrop_path')
  final String? backdropPath;

  Map<String, dynamic> toJson() => _$CollectionDtoToJson(this);

  MovieCollection toDomain() {
    return MovieCollection(
      id: id,
      name: name,
      posterPath: posterPath != null ? 'https://image.tmdb.org/t/p/w500$posterPath' : null,
      backdropPath: backdropPath != null ? 'https://image.tmdb.org/t/p/w500$backdropPath' : null,
    );
  }
}
