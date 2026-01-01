import 'package:json_annotation/json_annotation.dart';

class NumConverter implements JsonConverter<num, dynamic> {
  const NumConverter();

  @override
  num fromJson(dynamic json) {
    if (json == null) return 0;
    if (json is num) return json;
    return num.tryParse(json.toString()) ?? 0;
  }

  @override
  dynamic toJson(num object) => object;
}
