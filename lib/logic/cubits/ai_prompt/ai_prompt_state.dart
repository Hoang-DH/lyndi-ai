part of 'ai_prompt_cubit.dart';

@freezed
abstract class AIPromptState with _$AIPromptState {
  const factory AIPromptState.initial() = _Initial;
  const factory AIPromptState.loading() = _Loading;
  const factory AIPromptState.success({required List<AIPromptDto> prompts}) =
      _Success;
  const factory AIPromptState.error({required String message}) = _Error;
}
