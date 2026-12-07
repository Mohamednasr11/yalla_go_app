import 'package:image_picker/image_picker.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/upload_image/datasource/upload_image_datasource.dart';
import 'package:yalla_go_app/core/upload_image/model/upload_image_response.dart';
import 'package:yalla_go_app/core/utils/app_failure.dart';

class UploadImageRepo {
  const UploadImageRepo(this._datasource);

  final UploadImageDatasource _datasource;

  Future<ApiResult<UploadImageResponse>> uploadImage(XFile imageFile) async {
    try {
      final response = await _datasource.uploadImage(imageFile: imageFile);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(errorMessage);
    }
  }
}
