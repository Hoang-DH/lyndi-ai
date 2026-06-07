import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_gen_state.dart';
part 'video_gen_cubit.freezed.dart';

class VideoGenCubit extends Cubit<VideoGenState> {
  final VideoGenApiService videoGenApiService;

  VideoGenCubit({required this.videoGenApiService})
    : super(const VideoGenState.initial());

  Future<void> loadSections() async {
    emit(const VideoGenState.loading());
    try {
      final sections = await videoGenApiService.getSections();
      emit(VideoGenState.success(sections: sections));
    } catch (error) {
      if (error is AppErrorDto) {
        emit(
          VideoGenState.error(message: error.message ?? 'Something went wrong'),
        );
      } else {
        emit(const VideoGenState.error(message: 'Something went wrong'));
      }
    }
  }
}
