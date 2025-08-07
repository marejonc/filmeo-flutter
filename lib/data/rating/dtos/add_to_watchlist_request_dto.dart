import 'package:json_annotation/json_annotation.dart';

part 'add_to_watchlist_request_dto.g.dart';

@JsonSerializable()
class AddToWatchlistRequestDto {
  AddToWatchlistRequestDto({
    required this.mediaType,
    required this.mediaId,
    required this.watchlist,
  });

  factory AddToWatchlistRequestDto.fromJson(Map<String, dynamic> json) => _$AddToWatchlistRequestDtoFromJson(json);

  @JsonKey(name: 'media_type')
  final String mediaType;

  @JsonKey(name: 'media_id')
  final int mediaId;

  final bool watchlist;

  Map<String, dynamic> toJson() => _$AddToWatchlistRequestDtoToJson(this);
}
