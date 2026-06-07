import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'select_photo_state.dart';
part 'select_photo_cubit.freezed.dart';

class SelectPhotoCubit extends Cubit<SelectPhotoState> {
  final SelectPhotoApiService selectPhotoApiService;

  SelectPhotoCubit({required this.selectPhotoApiService})
    : super(const SelectPhotoState.initial());

  Future<void> loadPhotos() async {
    emit(const SelectPhotoState.loading());
    try {
      final photos = await selectPhotoApiService.getPhotos();
      // By default, select the first album photo (id starts with 'album_') if available
      final List<String> defaultSelectedIds = [];
      final firstAlbumPhoto = photos.where((p) => !p.isTemplate).firstOrNull;
      if (firstAlbumPhoto != null) {
        defaultSelectedIds.add(firstAlbumPhoto.id);
      } else if (photos.isNotEmpty) {
        defaultSelectedIds.add(photos.first.id);
      }

      emit(
        SelectPhotoState.success(
          photos: photos,
          selectedPhotoIds: defaultSelectedIds,
        ),
      );
    } catch (error) {
      if (error is AppErrorDto) {
        emit(SelectPhotoState.error(error.message ?? 'Something went wrong'));
      } else {
        emit(const SelectPhotoState.error('Something went wrong'));
      }
    }
  }

  void selectPhoto(String photoId) {
    state.maybeWhen(
      success: (photos, selectedPhotoIds) {
        final newSelection = List<String>.from(selectedPhotoIds);
        if (newSelection.contains(photoId)) {
          newSelection.remove(photoId);
        } else {
          newSelection.add(photoId);
        }
        emit(
          SelectPhotoState.success(
            photos: photos,
            selectedPhotoIds: newSelection,
          ),
        );
      },
      orElse: () {},
    );
  }

  void addPhoto(AlbumPhotoDto photo) {
    state.maybeWhen(
      success: (photos, selectedPhotoIds) {
        emit(
          SelectPhotoState.success(
            photos: [photo, ...photos],
            selectedPhotoIds: [...selectedPhotoIds, photo.id],
          ),
        );
      },
      orElse: () {},
    );
  }
}
