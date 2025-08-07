import 'package:json_annotation/json_annotation.dart';

part 'add_to_favorite_request_dto.g.dart';

@JsonSerializable()
class AddToFavoriteRequestDto {
  AddToFavoriteRequestDto({
    required this.mediaType,
    required this.mediaId,
    required this.favorite,
  });

  factory AddToFavoriteRequestDto.fromJson(Map<String, dynamic> json) => _$AddToFavoriteRequestDtoFromJson(json);

  @JsonKey(name: 'media_type')
  final String mediaType;

  @JsonKey(name: 'media_id')
  final int mediaId;

  final bool favorite;

  Map<String, dynamic> toJson() => _$AddToFavoriteRequestDtoToJson(this);
}
