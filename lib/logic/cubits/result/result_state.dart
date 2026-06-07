part of 'result_cubit.dart';

@freezed
abstract class ResultState with _$ResultState {
  const factory ResultState.initial() = _Initial;
  const factory ResultState.downloading() = _Downloading;
  const factory ResultState.downloaded() = _Downloaded;
  const factory ResultState.error({required String message}) = _Error;
}
