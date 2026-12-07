import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/repo/upload_image_repo.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/utils/image_picker.dart';

part 'upload_image_state.dart';
part 'upload_image_cubit.freezed.dart';

class UploadImageCubit extends Cubit<UploadImageState> {
  UploadImageCubit(this._imageRepo) : super(const UploadImageState.initial());
  final UploadImageRepo _imageRepo;
  String imageUrl = '';
  List<String> imageList = ['', '',''];
  List<String> updatedImageList = [];

  // pick image and save it and upload it to the server
  Future<void> uploadImage() async {
    final pickedImage = await ImagePickerFile().pickImage();
    if (pickedImage == null) return;
    emit(const UploadImageState.loading());
    final result = await _imageRepo.uploadImage(pickedImage);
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

  // pick image and save it and upload it to the server with list
  Future<void> uploadImageWithList({required int indexId}) async {
    final pickedImage = await ImagePickerFile().pickImage();
    if (pickedImage == null) return;
    emit(UploadImageState.loadingList(indexId));
    final result = await _imageRepo.uploadImage(pickedImage);
    result.when(
      success: (image) {
        imageList
          ..removeAt(indexId)
          ..insert(indexId, image.location ?? '');
        emit(const UploadImageState.success());
      },
      failure: (error) {
        emit(UploadImageState.error(message: error));
      },
    );
  }

  // Upload update image list
  Future<void> uploadUpdateImageList({
    required List<String> productImageList,
    required int indexId,
  }) async {
    final pickedImage = await ImagePickerFile().pickImage();
    if (pickedImage == null) return;
    emit(UploadImageState.loadingList(indexId));
    final result = await _imageRepo.uploadImage(pickedImage);
    result.when(
      success: (image) {
        updatedImageList = List.from(productImageList);
        updatedImageList
          ..removeAt(indexId)
          ..insert(indexId, image.location ?? '');
        emit(const UploadImageState.success());
      },
      failure: (error) {
        emit(UploadImageState.error(message: error));
      },
    );
  }

  // Remove Image
  void removeImage() {
    imageUrl = '';
    emit(UploadImageState.removeImage(imageUrl: imageUrl));
  }
}
