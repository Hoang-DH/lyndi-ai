part of 'gallery_cubit.dart';

@freezed
abstract class GalleryState with _$GalleryState {
  const factory GalleryState.initial() = _Initial;
  const factory GalleryState.loading() = _Loading;
  const factory GalleryState.success({required List<String> images}) = _Success;
  const factory GalleryState.error({required String message}) = _Error;
}
