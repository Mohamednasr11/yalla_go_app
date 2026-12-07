import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yalla_go_app/core/graph_ql/api_service.dart';
import 'package:yalla_go_app/core/upload_image/model/upload_image_response.dart';

class UploadImageDatasource {
  UploadImageDatasource(this._apiService);

  final ApiService _apiService;

  // Upload Image
  Future<UploadImageResponse> uploadImage({required XFile imageFile}) async {
    try {
      final multipartFile = await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.name,
      );

      final response = await _apiService.uploadImage(multipartFile);
      return response;
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }
}
