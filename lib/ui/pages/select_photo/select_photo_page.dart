import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';
import 'package:vnasa/lib.dart';

class SelectPhotoPageArguments {
  final String flowType; // 'ai_prompt', 'style', 'video_gen', etc.
  final String? initialPrompt;

  SelectPhotoPageArguments({required this.flowType, this.initialPrompt});
}

class SelectPhotoPage extends StatelessWidget {
  static const routeName = '/select-photo';

  const SelectPhotoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as SelectPhotoPageArguments?;
    return BlocProvider(
      create: (context) => GetIt.instance.get<SelectPhotoCubit>()..loadPhotos(),
      child: SelectPhotoView(flowArguments: args),
    );
  }
}

class SelectPhotoView extends StatefulWidget {
  final SelectPhotoPageArguments? flowArguments;
  const SelectPhotoView({super.key, this.flowArguments});

  @override
  State<SelectPhotoView> createState() => _SelectPhotoViewState();
}

class _SelectPhotoViewState extends State<SelectPhotoView> {
  Future<void> _handleCameraAction() async {
    final status = await Permission.camera.request();
    if (!mounted) return;

    if (status.isGranted) {
      try {
        final picker = ImagePicker();
        final XFile? image = await picker.pickImage(
          source: ImageSource.camera,
          imageQuality: 85,
        );
        if (!mounted) return;

        if (image != null) {
          final newPhoto = AlbumPhotoDto(
            id: 'local_${DateTime.now().millisecondsSinceEpoch}',
            imageUrl: image.path,
            isTemplate: false,
          );
          context.read<SelectPhotoCubit>().addPhoto(newPhoto);
        }
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to take photo: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } else if (status.isPermanentlyDenied) {
      showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Camera Permission'),
          content: const Text(
            'Camera permission is permanently denied. Please enable it in the app settings to take photos.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Color(0xFF5B5B5F)),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                openAppSettings();
              },
              child: const Text(
                'Settings',
                style: TextStyle(color: Color(0xFF8D38FD)),
              ),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Camera permission is required to take photos.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Back Button + Title + Next Action Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button + Title
                  Expanded(
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 24.w,
                            height: 24.h,
                            alignment: Alignment.center,
                            child: SvgPicture.asset(
                              Assets.icons.back,
                              width: 24.w,
                              height: 24.h,
                            ),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: Text(
                            S.of(context).select_photo_title,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'YuGothic',
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF19191A),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.w),

                  // Next Action Button
                  BlocBuilder<SelectPhotoCubit, SelectPhotoState>(
                    builder: (context, state) {
                      final selectedPhotoIds = state.maybeWhen(
                        success: (_, selectedPhotoIds) => selectedPhotoIds,
                        orElse: () => <String>[],
                      );

                      final isNotEmpty = selectedPhotoIds.isNotEmpty;

                      return GestureDetector(
                        onTap: isNotEmpty
                            ? () async {
                                final selectedPhoto = state.maybeWhen(
                                  success: (photos, _) => photos
                                      .where(
                                        (p) => selectedPhotoIds.contains(p.id),
                                      )
                                      .firstOrNull,
                                  orElse: () => null,
                                );
                                if (selectedPhoto != null) {
                                  AlbumPhotoDto photoToPass = selectedPhoto;
                                  if (selectedPhoto.assetEntity != null) {
                                    final file = await selectedPhoto.assetEntity!.file;
                                    if (file != null) {
                                      photoToPass = selectedPhoto.copyWith(imageUrl: file.path);
                                    }
                                  }
                                  if (!context.mounted) return;
                                  Navigator.pushNamed(
                                    context,
                                    CropPhotoPage.routeName,
                                    arguments: CropPhotoPageArguments(
                                      photo: photoToPass,
                                      flowArguments: widget.flowArguments,
                                    ),
                                  );
                                }
                              }
                            : null,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: isNotEmpty
                                ? const Color(0xFF8D38FD)
                                : const Color(0xFFAEAEB2),
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            selectedPhotoIds.length > 1
                                ? '${S.of(context).select_photo_next} (${selectedPhotoIds.length})'
                                : S.of(context).select_photo_next,
                            style: TextStyle(
                              fontFamily: 'YuGothic',
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            // Dropdown & Tabs Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Album Dropdown Selector
                  Flexible(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100.r),
                        border: Border.all(color: const Color(0xFFAEAEB2)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              S.of(context).select_photo_all_albums,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'YuGothic',
                                fontSize: 14.sp,
                                color: const Color(0xFF5B5B5F),
                              ),
                            ),
                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.keyboard_arrow_down,
                            size: 16.sp,
                            color: const Color(0xFF5B5B5F),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),

                  // Tabs
                  Row(
                    children: [
                      Text(
                        S.of(context).select_photo_recent,
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF8D38FD),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Text(
                        S.of(context).select_photo_portrait,
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 14.sp,
                          color: const Color(0xFFAEAEB2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            // Content Area
            Expanded(
              child: BlocBuilder<SelectPhotoCubit, SelectPhotoState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const _LoadingView(),
                    loading: () => const _LoadingView(),
                    error: (message) => _ErrorView(message: message),
                    success: (photos, selectedPhotoIds) {
                      final templates = photos
                          .where((p) => p.isTemplate)
                          .toList();
                      final albumPhotos = photos
                          .where((p) => !p.isTemplate)
                          .toList();

                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Quick Template Row (Camera + Templates)
                            SizedBox(
                              height: 104.h,
                              child: Row(
                                children: [
                                  // Camera Tile
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: _handleCameraAction,
                                      child: CustomPaint(
                                        painter: DashedBorderPainter(
                                          color: const Color(0xFF8D38FD),
                                          borderRadius: 8.r,
                                        ),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF7F2FF),
                                            borderRadius: BorderRadius.circular(
                                              8.r,
                                            ),
                                          ),
                                          child: Center(
                                            child: Icon(
                                              Icons.camera_alt_outlined,
                                              size: 28.sp,
                                              color: const Color(0xFF8D38FD),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),

                                  // Template Photo 1
                                  Expanded(
                                    child: templates.isNotEmpty
                                        ? _buildTemplateCard(
                                            context,
                                            templates[0],
                                          )
                                        : const SizedBox.shrink(),
                                  ),
                                  SizedBox(width: 8.w),

                                  // Template Photo 2
                                  Expanded(
                                    child: templates.length > 1
                                        ? _buildTemplateCard(
                                            context,
                                            templates[1],
                                          )
                                        : const SizedBox.shrink(),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 24.h),

                            // Sub-header Text
                            Text(
                              S.of(context).select_photo_recent_album,
                              style: TextStyle(
                                fontFamily: 'YuGothic',
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF5B5B5F),
                              ),
                            ),

                            SizedBox(height: 12.h),

                            // Album photos Grid
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 4,
                                    crossAxisSpacing: 8.w,
                                    mainAxisSpacing: 8.h,
                                    childAspectRatio: 1.0,
                                  ),
                              itemCount: albumPhotos.length,
                              itemBuilder: (context, index) {
                                final photo = albumPhotos[index];
                                final isSelected = selectedPhotoIds.contains(
                                  photo.id,
                                );
                                final selectionIndex = selectedPhotoIds.indexOf(
                                  photo.id,
                                );

                                return GestureDetector(
                                  onTap: () {
                                    context
                                        .read<SelectPhotoCubit>()
                                        .selectPhoto(photo.id);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.r),
                                      border: Border.all(
                                        color: isSelected
                                            ? const Color(0xFF8D38FD)
                                            : Colors.transparent,
                                        width: 2.r,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: isSelected
                                          ? EdgeInsets.all(1.r)
                                          : EdgeInsets.zero,
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              6.r,
                                            ),
                                            child: photo.assetEntity != null
                                                ? AssetEntityImage(
                                                    photo.assetEntity!,
                                                    isOriginal: false,
                                                    thumbnailSize: const ThumbnailSize(200, 200),
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context, error, stackTrace) {
                                                      return Container(
                                                        color: const Color(0xFFE5E5EA),
                                                        child: Icon(
                                                          Icons.image_not_supported,
                                                          color: const Color(0xFFAEAEB2),
                                                          size: 24.sp,
                                                        ),
                                                      );
                                                    },
                                                  )
                                                : photo.imageUrl.startsWith(
                                                    'http',
                                                  )
                                                    ? Image.network(
                                                        photo.imageUrl,
                                                        fit: BoxFit.cover,
                                                        loadingBuilder:
                                                            (
                                                              context,
                                                              child,
                                                              loadingProgress,
                                                            ) {
                                                              if (loadingProgress ==
                                                                  null) {
                                                                return child;
                                                              }
                                                              return Container(
                                                                color: const Color(
                                                                  0xFFF2F2F7,
                                                                ),
                                                                child: const Center(
                                                                  child: CircularProgressIndicator(
                                                                    strokeWidth: 2,
                                                                    valueColor:
                                                                        AlwaysStoppedAnimation<
                                                                          Color
                                                                        >(
                                                                          Color(
                                                                            0xFF8D38FD,
                                                                          ),
                                                                        ),
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                        errorBuilder:
                                                            (
                                                              context,
                                                              error,
                                                              stackTrace,
                                                            ) {
                                                              return Container(
                                                                color: const Color(
                                                                  0xFFE5E5EA,
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .image_not_supported,
                                                                  color:
                                                                      const Color(
                                                                        0xFFAEAEB2,
                                                                      ),
                                                                  size: 24.sp,
                                                                ),
                                                              );
                                                            },
                                                      )
                                                    : Image.file(
                                                        File(photo.imageUrl),
                                                        fit: BoxFit.cover,
                                                        errorBuilder:
                                                            (
                                                              context,
                                                              error,
                                                              stackTrace,
                                                            ) {
                                                              return Container(
                                                                color: const Color(
                                                                  0xFFE5E5EA,
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .image_not_supported,
                                                                  color:
                                                                      const Color(
                                                                        0xFFAEAEB2,
                                                                      ),
                                                                  size: 24.sp,
                                                                ),
                                                              );
                                                            },
                                                      ),
                                          ),
                                          if (isSelected)
                                            Positioned(
                                              top: 4.h,
                                              right: 4.w,
                                              child: Container(
                                                width: 18.w,
                                                height: 18.h,
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                    0xFF8D38FD,
                                                  ),
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: Colors.white,
                                                    width: 1.5.r,
                                                  ),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    '${selectionIndex + 1}',
                                                    style: TextStyle(
                                                      fontFamily: 'YuGothic',
                                                      fontSize: 10.sp,
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),

                            SizedBox(height: 24.h),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplateCard(BuildContext context, AlbumPhotoDto photo) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, 2),
            blurRadius: 4.r,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              photo.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: const Color(0xFFF2F2F7),
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF8D38FD),
                      ),
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFFE5E5EA),
                  child: Icon(
                    Icons.image_not_supported,
                    color: const Color(0xFFAEAEB2),
                    size: 24.sp,
                  ),
                );
              },
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                color: Colors.black.withValues(alpha: 0.4),
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: Text(
                  "Template",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'YuGothic',
                    fontSize: 10.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF8D38FD)),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;

  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'YuGothic',
            fontSize: 16.sp,
            color: const Color(0xFF19191A),
          ),
        ),
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double dashLength;
  final double borderRadius;

  DashedBorderPainter({
    this.color = const Color(0xFF8D38FD),
    this.strokeWidth = 1.5,
    this.gap = 5,
    this.dashLength = 5,
    this.borderRadius = 8,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashedPath = Path();

    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final double len = dashLength;
        dashedPath.addPath(
          metric.extractPath(distance, distance + len),
          Offset.zero,
        );
        distance += len + gap;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant DashedBorderPainter oldDelegate) =>
      color != oldDelegate.color ||
      strokeWidth != oldDelegate.strokeWidth ||
      gap != oldDelegate.gap ||
      dashLength != oldDelegate.dashLength ||
      borderRadius != oldDelegate.borderRadius;
}
