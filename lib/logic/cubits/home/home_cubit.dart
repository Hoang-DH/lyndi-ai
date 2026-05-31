import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeApiService homeApiService;

  HomeCubit({required this.homeApiService}) : super(const HomeState.initial());

  Future<void> loadSections() async {
    emit(const HomeState.loading());
    try {
      final sections = await homeApiService.getHomeSections();
      emit(HomeState.success(sections));
    } catch (error) {
      if (error is AppErrorDto) {
        emit(HomeState.error(error.message ?? 'Something went wrong'));
      } else {
        emit(const HomeState.error('Something went wrong'));
      }
    }
  }
}
