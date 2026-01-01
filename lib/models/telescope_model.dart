import 'package:admin/models/image_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../utils/converter.dart';
import 'brand_model.dart';
part 'telescope_model.freezed.dart';
part 'telescope_model.g.dart';

@unfreezed
abstract class Telescope with _$Telescope {
  @JsonSerializable(explicitToJson: true)
  factory Telescope({
    String? id,
    required String model,
    required Brand brand,
    required String type,
    required String dimension,
    required String focusType,
    required String mountType,

    @NumConverter() required num weightInPound,
    @NumConverter() required num lenDiameterInMM,
    @NumConverter() required num price,

    @NumConverter() @Default(0) num discount,
    @NumConverter() required num stock,
    @NumConverter() @Default(0.0) num avrRating,

    required ImageModel thumbnail,
    required List<ImageModel> additionalImage,
    String? description,
  }) = _Telescope;

  factory Telescope.fromJson(Map<String, dynamic> json) =>
      _$TelescopeFromJson(json);
}
