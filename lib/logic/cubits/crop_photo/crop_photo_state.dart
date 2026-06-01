part of 'crop_photo_cubit.dart';

@freezed
abstract class CropPhotoState with _$CropPhotoState {
  const factory CropPhotoState.initial({
    required String selectedRatio,
  }) = _Initial;

  const factory CropPhotoState.loading({
    required String selectedRatio,
  }) = _Loading;

  const factory CropPhotoState.success({
    required String selectedRatio,
    required String generatedImageUrl,
  }) = _Success;

  const factory CropPhotoState.error({
    required String selectedRatio,
    required String message,
  }) = _Error;
}
