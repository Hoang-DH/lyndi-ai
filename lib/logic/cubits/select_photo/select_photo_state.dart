part of 'select_photo_cubit.dart';

@freezed
class SelectPhotoState with _$SelectPhotoState {
  const factory SelectPhotoState.initial() = _Initial;
  const factory SelectPhotoState.loading() = _Loading;
  const factory SelectPhotoState.success({
    required List<AlbumPhotoDto> photos,
    @Default(<String>[]) List<String> selectedPhotoIds,
  }) = _Success;
  const factory SelectPhotoState.error(String message) = _Error;
}
