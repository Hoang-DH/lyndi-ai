import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'crop_photo_state.dart';
part 'crop_photo_cubit.freezed.dart';

class CropPhotoCubit extends Cubit<CropPhotoState> {
  final CropPhotoApiService cropPhotoApiService;

  CropPhotoCubit({required this.cropPhotoApiService})
    : super(const CropPhotoState.initial(selectedRatio: 'free'));

  void changeRatio(String ratio) {
    emit(
      state.maybeWhen(
        initial: (_) => CropPhotoState.initial(selectedRatio: ratio),
        loading: (_) => CropPhotoState.loading(selectedRatio: ratio),
        success: (_, generatedImageUrl) => CropPhotoState.success(
          selectedRatio: ratio,
          generatedImageUrl: generatedImageUrl,
        ),
        error: (_, message) =>
            CropPhotoState.error(selectedRatio: ratio, message: message),
        orElse: () => CropPhotoState.initial(selectedRatio: ratio),
      ),
    );
  }

  Future<void> generateCroppedPhoto(String imagePath, {String? prompt}) async {
    final currentRatio = state.selectedRatio;
    emit(CropPhotoState.loading(selectedRatio: currentRatio));

    try {
      final cropSettings = CropPhotoDto(
        imagePath: imagePath,
        selectedRatio: currentRatio,
        prompt: prompt,
      );
      final resultUrl = await cropPhotoApiService.generatePhoto(cropSettings);
      emit(
        CropPhotoState.success(
          selectedRatio: currentRatio,
          generatedImageUrl: resultUrl,
        ),
      );
    } catch (error) {
      if (error is AppErrorDto) {
        emit(
          CropPhotoState.error(
            selectedRatio: currentRatio,
            message: error.message ?? 'Something went wrong',
          ),
        );
      } else {
        emit(
          CropPhotoState.error(
            selectedRatio: currentRatio,
            message: 'Something went wrong',
          ),
        );
      }
    }
  }
}
