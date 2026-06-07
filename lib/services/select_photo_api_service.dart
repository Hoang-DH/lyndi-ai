import 'package:photo_manager/photo_manager.dart';
import 'package:vnasa/lib.dart';

abstract class SelectPhotoApiService {
  Future<List<AlbumPhotoDto>> getPhotos();
}

class SelectPhotoApiServiceImpl extends BaseApiService
    implements SelectPhotoApiService {
  @override
  Future<List<AlbumPhotoDto>> getPhotos() async {
    try {
      // 1. Get templates (simulate api call or fetch from mock assets)
      final List<AlbumPhotoDto> templates = [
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
      ];

      // 2. Request permission to access gallery
      final PermissionState permission = await PhotoManager.requestPermissionExtend();
      if (!permission.hasAccess) {
        // Return only templates if permission is denied
        return templates;
      }

      // 3. Fetch albums
      final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
        type: RequestType.image,
        hasAll: true,
      );

      if (albums.isEmpty) {
        return templates;
      }

      // 4. Fetch the first 80 assets from the "Recent" album (index 0 is typically recent/all)
      final List<AssetEntity> assets = await albums.first.getAssetListPaged(
        page: 0,
        size: 80,
      );

      // 5. Map assets to AlbumPhotoDto
      final List<AlbumPhotoDto> recentPhotos = [];
      for (final asset in assets) {
        recentPhotos.add(
          AlbumPhotoDto(
            id: asset.id,
            imageUrl: '', // Initialized empty, will be resolved to local path on navigation
            isTemplate: false,
            assetEntity: asset,
          ),
        );
      }

      return [...templates, ...recentPhotos];
    } catch (error) {
      throw getError(error);
    }
  }
}
