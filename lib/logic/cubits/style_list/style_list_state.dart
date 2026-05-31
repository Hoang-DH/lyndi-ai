part of 'style_list_cubit.dart';

@freezed
class StyleListState with _$StyleListState {
  const factory StyleListState.initial() = _Initial;
  const factory StyleListState.loading() = _Loading;
  const factory StyleListState.success({
    required List<StyleCardDto> cards,
    required String selectedCategoryId,
  }) = _Success;
  const factory StyleListState.error(String message) = _Error;
}
