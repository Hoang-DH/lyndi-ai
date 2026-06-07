import 'package:vnasa/lib.dart';

abstract class AIPromptApiService {
  Future<List<AIPromptDto>> getAIPrompts();
}

class AIPromptApiServiceImpl extends BaseApiService
    implements AIPromptApiService {
  @override
  Future<List<AIPromptDto>> getAIPrompts() async {
    try {
      // Simulate network latency
      await Future.delayed(const Duration(milliseconds: 500));

      return [
        const AIPromptDto(
          id: 'sunset',
          title: 'Sunset',
          description:
              "Hi, I'm Aria—your creative designer. I can help shape ide...",
          imageUrl:
              'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400&fit=crop&q=60',
        ),
        const AIPromptDto(
          id: 'cartoon',
          title: 'Cartoon',
          description:
              "Hi, I'm Aria—your creative designer. I can help shape ide...",
          imageUrl:
              'https://images.unsplash.com/photo-1578632767115-351597cf2477?w=400&fit=crop&q=60',
        ),
        const AIPromptDto(
          id: 'animal',
          title: 'Animal',
          description:
              "Hi, I'm Aria—your creative designer. I can help shape ide...",
          imageUrl:
              'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=400&fit=crop&q=60',
        ),
        const AIPromptDto(
          id: 'chibi',
          title: 'Chibi',
          description:
              "Hi, I'm Aria—your creative designer. I can help shape ide...",
          imageUrl:
              'https://images.unsplash.com/photo-1559251606-c623743a6d76?w=400&fit=crop&q=60',
        ),
      ];
    } catch (error) {
      throw getError(error);
    }
  }
}
