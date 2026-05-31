import 'package:vnasa/lib.dart';

abstract class HomeApiService {
  Future<List<StyleSectionDto>> getHomeSections();
  Future<List<StyleCardDto>> getCardsByCategory(String categoryId);
}

class HomeApiServiceImpl extends BaseApiService implements HomeApiService {
  @override
  Future<List<StyleSectionDto>> getHomeSections() async {
    try {
      // Simulate network latency
      await Future.delayed(const Duration(milliseconds: 500));

      return [
        StyleSectionDto(
          id: 'monochrome',
          title: 'Monochrome',
          items: [
            StyleCardDto(
              id: 'mono_1',
              title: 'Monochrome Soft Light',
              imageUrl:
                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&fit=crop&q=60',
            ),
            StyleCardDto(
              id: 'mono_2',
              title: 'BW Family Classic',
              imageUrl:
                  'https://images.unsplash.com/photo-1542038784456-1ea8e935640e?w=400&fit=crop&q=60',
            ),
            StyleCardDto(
              id: 'mono_3',
              title: 'Minimal Aesthetic',
              imageUrl:
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&fit=crop&q=60',
            ),
          ],
        ),
        StyleSectionDto(
          id: 'trending',
          title: 'Trending',
          items: [
            StyleCardDto(
              id: 'trend_1',
              title: 'Fantasy World',
              imageUrl:
                  'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=400&fit=crop&q=60',
            ),
            StyleCardDto(
              id: 'trend_2',
              title: 'Wallpaper Cartoon',
              imageUrl:
                  'https://images.unsplash.com/photo-1534447677768-be436bb09401?w=400&fit=crop&q=60',
            ),
            StyleCardDto(
              id: 'trend_3',
              title: 'Space Explorer',
              imageUrl:
                  'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=400&fit=crop&q=60',
            ),
          ],
        ),
        StyleSectionDto(
          id: 'holi_festival',
          title: 'Holi Festival',
          items: [
            StyleCardDto(
              id: 'holi_1',
              title: 'Colors of Holi',
              imageUrl:
                  'https://images.unsplash.com/photo-1506157786151-b8491531f063?w=400&fit=crop&q=60',
            ),
            StyleCardDto(
              id: 'holi_2',
              title: 'Festival Lights',
              imageUrl:
                  'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&fit=crop&q=60',
            ),
            StyleCardDto(
              id: 'holi_3',
              title: 'Holi Fun',
              imageUrl:
                  'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=400&fit=crop&q=60',
            ),
          ],
        ),
      ];
    } catch (error) {
      throw getError(error);
    }
  }

  @override
  Future<List<StyleCardDto>> getCardsByCategory(String categoryId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      if (categoryId == 'monochrome') {
        return [
          StyleCardDto(
            id: 'mono_1',
            title: 'Monochrome Soft Light',
            imageUrl:
                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'mono_2',
            title: 'BW Family Classic',
            imageUrl:
                'https://images.unsplash.com/photo-1542038784456-1ea8e935640e?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'mono_3',
            title: 'Minimal Aesthetic',
            imageUrl:
                'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'mono_4',
            title: 'Portrait',
            imageUrl:
                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'mono_5',
            title: 'Classic Mono',
            imageUrl:
                'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&fit=crop&q=60',
          ),
        ];
      } else if (categoryId == 'trending') {
        return [
          StyleCardDto(
            id: 'trend_1',
            title: 'Fantasy World',
            imageUrl:
                'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'trend_2',
            title: 'Wallpaper Cartoon',
            imageUrl:
                'https://images.unsplash.com/photo-1534447677768-be436bb09401?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'trend_3',
            title: 'Space Explorer',
            imageUrl:
                'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'trend_4',
            title: 'Aesthetic Art',
            imageUrl:
                'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'trend_5',
            title: 'Neon City',
            imageUrl:
                'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=400&fit=crop&q=60',
          ),
        ];
      } else if (categoryId == 'holi_festival') {
        return [
          StyleCardDto(
            id: 'holi_1',
            title: 'Colors of Holi',
            imageUrl:
                'https://images.unsplash.com/photo-1506157786151-b8491531f063?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'holi_2',
            title: 'Festival Lights',
            imageUrl:
                'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'holi_3',
            title: 'Holi Fun',
            imageUrl:
                'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'holi_4',
            title: 'Holi Friend',
            imageUrl:
                'https://images.unsplash.com/photo-1504196606672-aef5c9cefc92?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'holi_5',
            title: 'Holi Landscape',
            imageUrl:
                'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'holi_6',
            title: 'Holi Cartoon',
            imageUrl:
                'https://images.unsplash.com/photo-1501854140801-50d01698950b?w=400&fit=crop&q=60',
          ),
          StyleCardDto(
            id: 'holi_7',
            title: 'Holi Vibe',
            imageUrl:
                'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=400&fit=crop&q=60',
          ),
        ];
      }
      return [];
    } catch (error) {
      throw getError(error);
    }
  }
}
