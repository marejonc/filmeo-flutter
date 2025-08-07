import 'package:filmeo/domain/features/movie_details/models/production_company.dart';
import 'package:json_annotation/json_annotation.dart';

part 'production_company_dto.g.dart';

@JsonSerializable()
class ProductionCompanyDto {
  ProductionCompanyDto({
    required this.id,
    required this.logoPath,
    required this.name,
    required this.originCountry,
  });

  factory ProductionCompanyDto.fromJson(Map<String, dynamic> json) => _$ProductionCompanyDtoFromJson(json);

  final int id;
  @JsonKey(name: 'logo_path')
  final String? logoPath;
  final String name;
  @JsonKey(name: 'origin_country')
  final String originCountry;

  Map<String, dynamic> toJson() => _$ProductionCompanyDtoToJson(this);

  ProductionCompany toDomain() {
    return ProductionCompany(
      id: id,
      logoPath: logoPath != null ? 'https://image.tmdb.org/t/p/w500$logoPath' : null,
      name: name,
      originCountry: originCountry,
    );
  }
}
