// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_image_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadImageResponse _$UploadImageResponseFromJson(Map<String, dynamic> json) =>
    UploadImageResponse(
      originalName: json['originalName'] as String?,
      filename: json['filename'] as String?,
      location: json['location'] as String?,
    );

Map<String, dynamic> _$UploadImageResponseToJson(
  UploadImageResponse instance,
) => <String, dynamic>{
  'originalName': instance.originalName,
  'filename': instance.filename,
  'location': instance.location,
};
