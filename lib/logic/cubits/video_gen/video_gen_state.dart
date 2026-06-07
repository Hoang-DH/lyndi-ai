part of 'video_gen_cubit.dart';

@freezed
abstract class VideoGenState with _$VideoGenState {
  const factory VideoGenState.initial() = _Initial;
  const factory VideoGenState.loading() = _Loading;
  const factory VideoGenState.success({
    required List<VideoGenSectionDto> sections,
  }) = _Success;
  const factory VideoGenState.error({required String message}) = _Error;
}
