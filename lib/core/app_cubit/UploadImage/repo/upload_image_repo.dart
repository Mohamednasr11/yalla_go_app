import 'package:image_picker/image_picker.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/datasource/upload_image_datasource.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/upload_image/model/upload_image_response.dart';

class UploadImageRepo {
  UploadImageRepo(this._imageDatasource);

  final UploadImageDatasource _imageDatasource;

  // Upload Image
  Future<ApiResult<UploadImageResponse>> uploadImage(XFile imageFile) async {
    try {
      final response = await _imageDatasource.uploadImage(imageFile: imageFile);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }
}
