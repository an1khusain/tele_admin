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
  weightInPound: const NumConverter().fromJson(json['weightInPound']),
  lenDiameterInMM: const NumConverter().fromJson(json['lenDiameterInMM']),
  price: const NumConverter().fromJson(json['price']),
  discount:
      json['discount'] == null
          ? 0
          : const NumConverter().fromJson(json['discount']),
  stock: const NumConverter().fromJson(json['stock']),
  avrRating:
      json['avrRating'] == null
          ? 0.0
          : const NumConverter().fromJson(json['avrRating']),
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
  'weightInPound': const NumConverter().toJson(instance.weightInPound),
  'lenDiameterInMM': const NumConverter().toJson(instance.lenDiameterInMM),
  'price': const NumConverter().toJson(instance.price),
  'discount': const NumConverter().toJson(instance.discount),
  'stock': const NumConverter().toJson(instance.stock),
  'avrRating': const NumConverter().toJson(instance.avrRating),
  'thumbnail': instance.thumbnail.toJson(),
  'additionalImage': instance.additionalImage.map((e) => e.toJson()).toList(),
  'description': instance.description,
};
