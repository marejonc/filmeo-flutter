import 'package:filmeo/domain/features/rating/models/movie_account_states.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_account_states_dto.g.dart';

@JsonSerializable()
class MovieAccountStatesDto {
  MovieAccountStatesDto({
    required this.id,
    required this.favorite,
    required this.watchlist,
    required this.rated,
  });

  factory MovieAccountStatesDto.fromJson(Map<String, dynamic> json) => _$MovieAccountStatesDtoFromJson(json);

  final int id;
  final bool favorite;
  @JsonKey(fromJson: _rateFromJson)
  final double rated;
  final bool watchlist;

  Map<String, dynamic> toJson() => _$MovieAccountStatesDtoToJson(this);

  MovieAccountStates toDomain() {
    return MovieAccountStates(
      id: id,
      isFavorite: favorite,
      isInWatchlist: watchlist,
      userRating: rated,
    );
  }
}

double _rateFromJson(dynamic value) {
  return switch (value) {
    {'value': final double rate} => rate,
    final _ => 0.0,
  };
}
