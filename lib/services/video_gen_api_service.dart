import 'package:vnasa/lib.dart';

abstract class VideoGenApiService {
  Future<List<VideoGenSectionDto>> getSections();
}

class VideoGenApiServiceImpl extends BaseApiService
    implements VideoGenApiService {
  @override
  Future<List<VideoGenSectionDto>> getSections() async {
    try {
      // Simulate network latency
      await Future.delayed(const Duration(milliseconds: 500));

      return [
        const VideoGenSectionDto(
          id: 'danceboo',
          title: 'Danceboo',
          items: [
            VideoGenDto(
              id: 'danceboo_soda_pop',
              title: 'Soda Pop',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1496440737103-cd596325d314?w=400&fit=crop&q=60',
            ),
            VideoGenDto(
              id: 'danceboo_girl_dance',
              title: 'Girl Dance',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1518609878373-06d740f60d8b?w=400&fit=crop&q=60',
            ),
            VideoGenDto(
              id: 'danceboo_afro_beat',
              title: 'Afro Beat',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1535525153316-8e3e6e49f8e5?w=400&fit=crop&q=60',
            ),
          ],
        ),
        const VideoGenSectionDto(
          id: 'trending',
          title: 'Trending',
          items: [
            VideoGenDto(
              id: 'trending_soda_pop',
              title: 'Soda Pop',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1485846234645-a62644f84728?w=400&fit=crop&q=60',
            ),
            VideoGenDto(
              id: 'trending_soda_pop_2',
              title: 'Soda Pop',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=400&fit=crop&q=60',
            ),
            VideoGenDto(
              id: 'trending_vibes',
              title: 'Good Vibes',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1504196606672-aef5c9cefc92?w=400&fit=crop&q=60',
            ),
          ],
        ),
        const VideoGenSectionDto(
          id: 'memory',
          title: 'Memory',
          items: [
            VideoGenDto(
              id: 'memory_nostalgia',
              title: 'Nostalgia',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1493514789931-586cb221d7a7?w=400&fit=crop&q=60',
            ),
            VideoGenDto(
              id: 'memory_vintage',
              title: 'Vintage',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1518621736915-f3b1c41bfd00?w=400&fit=crop&q=60',
            ),
            VideoGenDto(
              id: 'memory_retro',
              title: 'Retro',
              thumbnailUrl:
                  'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=400&fit=crop&q=60',
            ),
          ],
        ),
      ];
    } catch (error) {
      throw getError(error);
    }
  }
}
