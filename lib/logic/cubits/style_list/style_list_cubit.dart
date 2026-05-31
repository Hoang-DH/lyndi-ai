import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'style_list_state.dart';
part 'style_list_cubit.freezed.dart';

class StyleListCubit extends Cubit<StyleListState> {
  final HomeApiService homeApiService;

  StyleListCubit({required this.homeApiService})
    : super(const StyleListState.initial());

  Future<void> loadCategory(String categoryId) async {
    emit(const StyleListState.loading());
    try {
      final cards = await homeApiService.getCardsByCategory(categoryId);
      emit(
        StyleListState.success(cards: cards, selectedCategoryId: categoryId),
      );
    } catch (error) {
      if (error is AppErrorDto) {
        emit(StyleListState.error(error.message ?? 'Something went wrong'));
      } else {
        emit(const StyleListState.error('Something went wrong'));
      }
    }
  }
}
