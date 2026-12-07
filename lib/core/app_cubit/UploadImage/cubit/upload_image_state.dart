part of 'upload_image_cubit.dart';

@freezed
class UploadImageState with _$UploadImageState {
  // initial
  const factory UploadImageState.initial() = _InitialState;

  // loading
  const factory UploadImageState.loading() = _Loading;

  // loading list
  const factory UploadImageState.loadingList(int index) = _LoadingList;

  // success
  const factory UploadImageState.success() = _Success;

  // remove
  const factory UploadImageState.removeImage({required String imageUrl}) =
  _RemoveState;

  // error
  const factory UploadImageState.error({required String message}) = _ErrorState;
}
