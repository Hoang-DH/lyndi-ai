import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'gallery_state.dart';
part 'gallery_cubit.freezed.dart';

class GalleryCubit extends Cubit<GalleryState> {
  final GalleryApiService galleryApiService;

  GalleryCubit({required this.galleryApiService})
    : super(const GalleryState.initial());

  Future<void> loadImages() async {
    emit(const GalleryState.loading());
    try {
      final images = await galleryApiService.getImages();
      emit(GalleryState.success(images: images));
    } catch (error) {
      if (error is AppErrorDto) {
        emit(
          GalleryState.error(message: error.message ?? 'Something went wrong'),
        );
      } else {
        emit(const GalleryState.error(message: 'Something went wrong'));
      }
    }
  }
}
