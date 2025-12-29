// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'telescope_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Telescope _$TelescopeFromJson(Map<String, dynamic> json) => _Telescope(
  id: json['id'] as String?,
  model: json['model'] as String,
  brand: Brand.fromJson(json['brand'] as Map<String, dynamic>),
  type: json['type'] as String,
  dimension: json['dimension'] as String,
  focusType: json['focusType'] as String,
  mountType: json['mountType'] as String,
  weightInPound: json['weightInPound'] as num,
  lenDiameterInMM: json['lenDiameterInMM'] as num,
  price: json['price'] as num,
  discount: json['discount'] as num? ?? 0,
  stock: json['stock'] as num,
  avrRating: json['avrRating'] as num? ?? 0.0,
  thumbnail: ImageModel.fromJson(json['thumbnail'] as Map<String, dynamic>),
  additionalImage:
      (json['additionalImage'] as List<dynamic>)
          .map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
  description: json['description'] as String?,
);

Map<String, dynamic> _$TelescopeToJson(
  _Telescope instance,
) => <String, dynamic>{
  'id': instance.id,
  'model': instance.model,
  'brand': instance.brand.toJson(),
  'type': instance.type,
  'dimension': instance.dimension,
  'focusType': instance.focusType,
  'mountType': instance.mountType,
  'weightInPound': instance.weightInPound,
  'lenDiameterInMM': instance.lenDiameterInMM,
  'price': instance.price,
  'discount': instance.discount,
  'stock': instance.stock,
  'avrRating': instance.avrRating,
  'thumbnail': instance.thumbnail.toJson(),
  'additionalImage': instance.additionalImage.map((e) => e.toJson()).toList(),
  'description': instance.description,
};
