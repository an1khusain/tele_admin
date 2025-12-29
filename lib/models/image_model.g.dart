// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImageModel _$ImageModelFromJson(Map<String, dynamic> json) => _ImageModel(
  imageName: json['imageName'] as String,
  imageDescription: json['imageDescription'] as String,
  downloadUrl: json['downloadUrl'] as String,
);

Map<String, dynamic> _$ImageModelToJson(_ImageModel instance) =>
    <String, dynamic>{
      'imageName': instance.imageName,
      'imageDescription': instance.imageDescription,
      'downloadUrl': instance.downloadUrl,
    };
