// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  (json['id'] as num?)?.toInt(),
  json['title'] as String?,
  (json['price'] as num?)?.toDouble(),
  json['description'] as String?,
  json['category'] as String?,
  (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'price': instance.price,
      'description': instance.description,
      'category': instance.category,
      'images': instance.images,
    };
