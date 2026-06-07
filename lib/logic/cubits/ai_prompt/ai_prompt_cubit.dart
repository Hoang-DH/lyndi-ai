import 'package:vnasa/lib.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_prompt_state.dart';
part 'ai_prompt_cubit.freezed.dart';

class AIPromptCubit extends Cubit<AIPromptState> {
  final AIPromptApiService aiPromptApiService;

  AIPromptCubit({required this.aiPromptApiService})
    : super(const AIPromptState.initial());

  Future<void> loadPrompts() async {
    emit(const AIPromptState.loading());
    try {
      final prompts = await aiPromptApiService.getAIPrompts();
      emit(AIPromptState.success(prompts: prompts));
    } catch (error) {
      if (error is AppErrorDto) {
        emit(
          AIPromptState.error(message: error.message ?? 'Something went wrong'),
        );
      } else {
        emit(const AIPromptState.error(message: 'Something went wrong'));
      }
    }
  }
}
