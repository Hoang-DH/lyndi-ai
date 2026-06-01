import 'package:vnasa/lib.dart';

abstract class SelectPhotoApiService {
  Future<List<AlbumPhotoDto>> getPhotos();
}

class SelectPhotoApiServiceImpl extends BaseApiService
    implements SelectPhotoApiService {
  @override
  Future<List<AlbumPhotoDto>> getPhotos() async {
    try {
      // Simulate network latency
      await Future.delayed(const Duration(milliseconds: 300));

      return [
        // Templates (is_template = true)
        AlbumPhotoDto(
          id: 'temp_1',
          imageUrl:
              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&fit=crop&q=60',
          isTemplate: true,
        ),
        AlbumPhotoDto(
          id: 'temp_2',
          imageUrl:
              'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&fit=crop&q=60',
          isTemplate: true,
        ),

        // Recent Album Photos (is_template = false)
        AlbumPhotoDto(
          id: 'album_1',
          imageUrl:
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_2',
          imageUrl:
              'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_3',
          imageUrl:
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_4',
          imageUrl:
              'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_5',
          imageUrl:
              'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_6',
          imageUrl:
              'https://images.unsplash.com/photo-1501196354995-cbb51c65aaea?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_7',
          imageUrl:
              'https://images.unsplash.com/photo-1488426862026-3ee34a7d66df?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_8',
          imageUrl:
              'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_9',
          imageUrl:
              'https://images.unsplash.com/photo-1542206395-9feb3edaa68d?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_10',
          imageUrl:
              'https://images.unsplash.com/photo-1522075469751-3a6694fb2f61?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_11',
          imageUrl:
              'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
        AlbumPhotoDto(
          id: 'album_12',
          imageUrl:
              'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&fit=crop&q=60',
          isTemplate: false,
        ),
      ];
    } catch (error) {
      throw getError(error);
    }
  }
}
