part of 'upload_image_cubit.dart';

@freezed
class UploadImageState with _$UploadImageState {
  const factory UploadImageState.initial() = _Initial;

  const factory UploadImageState.loading() = _Loading;
  
  const factory UploadImageState.loadingList(int index) = _LoadingList;

  const factory UploadImageState.success() = _Success;

  const factory UploadImageState.removeImage({
    required String imageUrl,
  }) = _RemoveImageState;

  const factory UploadImageState.error({
    required String message,
  }) = _ErrorState;
}
