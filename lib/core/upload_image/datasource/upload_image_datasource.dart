import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:yalla_go_app/core/graph_ql/api_service.dart';
import 'package:yalla_go_app/core/upload_image/model/upload_image_response.dart';

class UploadImageDatasource {
  const UploadImageDatasource(this._apiService);

  final ApiService _apiService;

  Future<UploadImageResponse> uploadImage({required XFile imageFile}) async {
    try {
      final multiPart = await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.name,
      );
      final response = await _apiService.uploadImage(multiPart);
      return response;
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }
}
