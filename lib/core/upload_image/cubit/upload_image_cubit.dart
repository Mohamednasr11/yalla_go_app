import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/upload_image/repo/upload_image_repo.dart';
import 'package:yalla_go_app/core/utils/image_picker.dart';

part 'upload_image_cubit.freezed.dart';

part 'upload_image_state.dart';

class UploadImageCubit extends Cubit<UploadImageState> {
  UploadImageCubit(this._imageRepo) : super(const UploadImageState.initial());
  final UploadImageRepo _imageRepo;
  String imageUrl = '';

  /// Upload Image and save it in file and upload it to server
  Future<void> uploadImage() async {
    final pickImage = await ImagePickerFile().pickImage();
    if (pickImage == null) return;
    emit(const UploadImageState.loading());
    final result = await _imageRepo.uploadImage(pickImage);
    result.when(
      success: (image) {
        imageUrl = image.location ?? '';
        emit(const UploadImageState.success());
      },
      failure: (error) {
        emit(UploadImageState.error(message: error));
      },
    );
  }

  /// Remove Image
  void removeImage() {
    imageUrl = '';
    emit(UploadImageState.removeImage(imageUrl: imageUrl));
  }
}
