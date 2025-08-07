import 'package:filmeo/domain/features/movie_details/models/production_country.dart';
import 'package:json_annotation/json_annotation.dart';

part 'production_country_dto.g.dart';

@JsonSerializable()
class ProductionCountryDto {
  ProductionCountryDto({
    required this.iso31661,
    required this.name,
  });

  factory ProductionCountryDto.fromJson(Map<String, dynamic> json) => _$ProductionCountryDtoFromJson(json);

  @JsonKey(name: 'iso_3166_1')
  final String iso31661;
  final String name;

  Map<String, dynamic> toJson() => _$ProductionCountryDtoToJson(this);

  ProductionCountry toDomain() {
    return ProductionCountry(
      iso31661: iso31661,
      name: name,
    );
  }
}
