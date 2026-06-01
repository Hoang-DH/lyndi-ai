import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:vnasa/lib.dart';

class CropPhotoPage extends StatelessWidget {
  static const routeName = '/crop-photo';
  final AlbumPhotoDto photo;

  const CropPhotoPage({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetIt.instance.get<CropPhotoCubit>(),
      child: CropPhotoView(photo: photo),
    );
  }
}

class CropPhotoView extends StatefulWidget {
  final AlbumPhotoDto photo;

  const CropPhotoView({super.key, required this.photo});

  @override
  State<CropPhotoView> createState() => _CropPhotoViewState();
}

enum _HandleType {
  topLeft,
  topRight,
  bottomLeft,
  bottomRight,
  top,
  bottom,
  left,
  right,
}

class _CropPhotoViewState extends State<CropPhotoView> {
  double _left = 0.0;
  double _top = 0.0;
  double _width = 300.0;
  double _height = 300.0;
  bool _isInitialized = false;
  String _lastRatio = '';

  double _clamp(double value, double minVal, double maxVal) {
    if (maxVal < minVal) return minVal;
    return value.clamp(minVal, maxVal);
  }

  void _initOrUpdateCropRectSync(String ratio) {
    final double containerWidth = 335.w;
    final double containerHeight = 400.h;

    if (ratio == 'free') {
      _width = containerWidth;
      _height = containerHeight;
      _left = 0.0;
      _top = 0.0;
      _isInitialized = true;
      _lastRatio = ratio;
      return;
    }

    double aspect = 1.0;
    if (ratio == '3:4') {
      aspect = 3.0 / 4.0;
    } else if (ratio == '9:16') {
      aspect = 9.0 / 16.0;
    } else if (ratio == '2:3') {
      aspect = 2.0 / 3.0;
    }

    double targetWidth = containerWidth * 0.85;
    double targetHeight = targetWidth / aspect;

    if (targetHeight > containerHeight * 0.85) {
      targetHeight = containerHeight * 0.85;
      targetWidth = targetHeight * aspect;
    }

    _width = targetWidth;
    _height = targetHeight;
    _left = (containerWidth - targetWidth) / 2;
    _top = (containerHeight - targetHeight) / 2;
    _isInitialized = true;
    _lastRatio = ratio;
  }

  void _resizeCropBox({
    required _HandleType draggedHandle,
    required double dx,
    required double dy,
    required double aspect,
    required bool isLocked,
    required double containerWidth,
    required double containerHeight,
  }) {
    const double minSize = 60.0;

    setState(() {
      if (!isLocked) {
        // Freeform resizing: adjust width and height independently
        switch (draggedHandle) {
          case _HandleType.bottomRight:
            _width = _clamp(_width + dx, minSize, containerWidth - _left);
            _height = _clamp(_height + dy, minSize, containerHeight - _top);
            break;

          case _HandleType.bottomLeft:
            double maxAllowedWidth = _left + _width;
            double newWidth = _clamp(_width - dx, minSize, maxAllowedWidth);
            _left = _left + (_width - newWidth);
            _width = newWidth;
            _height = _clamp(_height + dy, minSize, containerHeight - _top);
            break;

          case _HandleType.topRight:
            _width = _clamp(_width + dx, minSize, containerWidth - _left);
            double maxAllowedHeight = _top + _height;
            double newHeight = _clamp(_height - dy, minSize, maxAllowedHeight);
            _top = _top + (_height - newHeight);
            _height = newHeight;
            break;

          case _HandleType.topLeft:
            double maxAllowedWidth = _left + _width;
            double newWidth = _clamp(_width - dx, minSize, maxAllowedWidth);
            _left = _left + (_width - newWidth);
            _width = newWidth;

            double maxAllowedHeight = _top + _height;
            double newHeight = _clamp(_height - dy, minSize, maxAllowedHeight);
            _top = _top + (_height - newHeight);
            _height = newHeight;
            break;

          case _HandleType.top:
            double maxAllowedHeight = _top + _height;
            double newHeight = _clamp(_height - dy, minSize, maxAllowedHeight);
            _top = _top + (_height - newHeight);
            _height = newHeight;
            break;

          case _HandleType.bottom:
            _height = _clamp(_height + dy, minSize, containerHeight - _top);
            break;

          case _HandleType.left:
            double maxAllowedWidth = _left + _width;
            double newWidth = _clamp(_width - dx, minSize, maxAllowedWidth);
            _left = _left + (_width - newWidth);
            _width = newWidth;
            break;

          case _HandleType.right:
            _width = _clamp(_width + dx, minSize, containerWidth - _left);
            break;
        }
      } else {
        // Locked aspect ratio resizing
        switch (draggedHandle) {
          case _HandleType.bottomRight:
            double maxWidth = (containerHeight - _top) * aspect;
            double allowedWidth = _clamp(containerWidth - _left, minSize, maxWidth);
            double newWidth = _clamp(_width + dx, minSize, allowedWidth);
            _width = newWidth;
            _height = newWidth / aspect;
            break;

          case _HandleType.bottomLeft:
            double maxWidth = (containerHeight - _top) * aspect;
            double allowedWidth = _clamp(_left + _width, minSize, maxWidth);
            double newWidth = _clamp(_width - dx, minSize, allowedWidth);
            _left = _left + (_width - newWidth);
            _width = newWidth;
            _height = newWidth / aspect;
            break;

          case _HandleType.topRight:
            double maxWidth = (_top + _height) * aspect;
            double allowedWidth = _clamp(containerWidth - _left, minSize, maxWidth);
            double newWidth = _clamp(_width + dx, minSize, allowedWidth);
            double newHeight = newWidth / aspect;
            _top = _top + (_height - newHeight);
            _width = newWidth;
            _height = newHeight;
            break;

          case _HandleType.topLeft:
            double maxWidth = (_top + _height) * aspect;
            double allowedWidth = _clamp(_left + _width, minSize, maxWidth);
            double newWidth = _clamp(_width - dx, minSize, allowedWidth);
            double newHeight = newWidth / aspect;
            _left = _left + (_width - newWidth);
            _top = _top + (_height - newHeight);
            _width = newWidth;
            _height = newHeight;
            break;

          case _HandleType.top:
            double maxHorizontalSpan = min(_left, containerWidth - _left - _width);
            double maxWidthLimit = _width + 2 * maxHorizontalSpan;
            double maxHeight = min(_top + _height, maxWidthLimit / aspect);
            double newHeight = _clamp(_height - dy, minSize, maxHeight);
            double newWidth = newHeight * aspect;
            _left = _left - (newWidth - _width) / 2;
            _top = _top + (_height - newHeight);
            _width = newWidth;
            _height = newHeight;
            break;

          case _HandleType.bottom:
            double maxHorizontalSpan = min(_left, containerWidth - _left - _width);
            double maxWidthLimit = _width + 2 * maxHorizontalSpan;
            double maxHeight = min(containerHeight - _top, maxWidthLimit / aspect);
            double newHeight = _clamp(_height + dy, minSize, maxHeight);
            double newWidth = newHeight * aspect;
            _left = _left - (newWidth - _width) / 2;
            _width = newWidth;
            _height = newHeight;
            break;

          case _HandleType.left:
            double maxVerticalSpan = min(_top, containerHeight - _top - _height);
            double maxHeightLimit = _height + 2 * maxVerticalSpan;
            double maxWidth = min(_left + _width, maxHeightLimit * aspect);
            double newWidth = _clamp(_width - dx, minSize, maxWidth);
            double newHeight = newWidth / aspect;
            _top = _top - (newHeight - _height) / 2;
            _left = _left + (_width - newWidth);
            _width = newWidth;
            _height = newHeight;
            break;

          case _HandleType.right:
            double maxVerticalSpan = min(_top, containerHeight - _top - _height);
            double maxHeightLimit = _height + 2 * maxVerticalSpan;
            double maxWidth = min(containerWidth - _left, maxHeightLimit * aspect);
            double newWidth = _clamp(_width + dx, minSize, maxWidth);
            double newHeight = newWidth / aspect;
            _top = _top - (newHeight - _height) / 2;
            _width = newWidth;
            _height = newHeight;
            break;
        }
      }
    });
  }

  void _moveCropBox({
    required double dx,
    required double dy,
    required double containerWidth,
    required double containerHeight,
  }) {
    setState(() {
      _left = (_left + dx).clamp(0.0, containerWidth - _width);
      _top = (_top + dy).clamp(0.0, containerHeight - _height);
    });
  }

  Widget _buildCornerHandle({required Function(double dx, double dy) onDrag}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanUpdate: (details) {
        onDrag(details.delta.dx, details.delta.dy);
      },
      child: Container(
        width: 30.w,
        height: 30.h,
        alignment: Alignment.center,
        color: Colors.transparent,
        child: Container(
          width: 10.w,
          height: 10.h,
          decoration: const BoxDecoration(
            color: Color(0xFF8D38FD),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _buildSideHandle({
    required double width,
    required double height,
    required Function(double dx, double dy) onDrag,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanUpdate: (details) {
        onDrag(details.delta.dx, details.delta.dy);
      },
      child: Container(
        width: width,
        height: height,
        color: Colors.transparent,
      ),
    );
  }

  Widget _buildRatioCard(String ratio, String label, String currentRatio) {
    final isSelected = ratio == currentRatio;
    final activeColor = const Color(0xFF8D38FD);
    final inactiveColor = const Color(0xFFAEAEB2);

    double width = 32.w;
    double height = 32.h;
    if (ratio == '3:4') {
      width = 24.w;
      height = 32.h;
    } else if (ratio == '9:16') {
      width = 18.w;
      height = 32.h;
    } else if (ratio == '2:3') {
      width = 21.w;
      height = 32.h;
    }

    return GestureDetector(
      onTap: () {
        context.read<CropPhotoCubit>().changeRatio(ratio);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36.w,
            height: 36.h,
            alignment: Alignment.center,
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.r),
                border: Border.all(
                  color: isSelected ? activeColor : inactiveColor,
                  width: isSelected ? 2.r : 1.5.r,
                ),
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'YuGothic',
              fontSize: 12.sp,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected ? activeColor : const Color(0xFF5B5B5F),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCroppingViewport(String ratio) {
    final double containerWidth = 335.w;
    final double containerHeight = 400.h;
    final bool isLocked = ratio != 'free';

    double aspect = 1.0;
    if (isLocked) {
      if (ratio == '3:4') {
        aspect = 3.0 / 4.0;
      } else if (ratio == '9:16') {
        aspect = 9.0 / 16.0;
      } else if (ratio == '2:3') {
        aspect = 2.0 / 3.0;
      }
    }

    return SizedBox(
      width: containerWidth,
      height: containerHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background Image + Mask Overlay (Clipped)
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: widget.photo.imageUrl.startsWith('http')
                        ? Image.network(
                            widget.photo.imageUrl,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            File(widget.photo.imageUrl),
                            fit: BoxFit.cover,
                          ),
                  ),

                  // Mask Overlay - Left
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    width: _left.clamp(0, containerWidth),
                    child: Container(color: Colors.black54),
                  ),
                  // Mask Overlay - Right
                  Positioned(
                    left: (_left + _width).clamp(0, containerWidth),
                    top: 0,
                    bottom: 0,
                    right: 0,
                    child: Container(color: Colors.black54),
                  ),
                  // Mask Overlay - Top
                  Positioned(
                    left: _left.clamp(0, containerWidth),
                    top: 0,
                    width: _width.clamp(0, containerWidth),
                    height: _top.clamp(0, containerHeight),
                    child: Container(color: Colors.black54),
                  ),
                  // Mask Overlay - Bottom
                  Positioned(
                    left: _left.clamp(0, containerWidth),
                    top: (_top + _height).clamp(0, containerHeight),
                    width: _width.clamp(0, containerWidth),
                    bottom: 0,
                    child: Container(color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),

          // Viewport Box (Border + Gridlines)
          Positioned(
            left: _left,
            top: _top,
            width: _width,
            height: _height,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanUpdate: (details) {
                _moveCropBox(
                  dx: details.delta.dx,
                  dy: details.delta.dy,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF8D38FD), width: 2.r),
                ),
                child: Stack(
                  children: [
                    // Grid lines (vertical)
                    Positioned.fill(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(width: 1.r, color: Colors.white30),
                          Container(width: 1.r, color: Colors.white30),
                        ],
                      ),
                    ),
                    // Grid lines (horizontal)
                    Positioned.fill(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(height: 1.r, color: Colors.white30),
                          Container(height: 1.r, color: Colors.white30),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Draggable Sides (Handles)
          // Top Side
          Positioned(
            left: _left + 15.w,
            top: _top - 10.h,
            width: max(0.0, _width - 30.w),
            height: 20.h,
            child: _buildSideHandle(
              width: max(0.0, _width - 30.w),
              height: 20.h,
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.top,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),
          // Bottom Side
          Positioned(
            left: _left + 15.w,
            top: _top + _height - 10.h,
            width: max(0.0, _width - 30.w),
            height: 20.h,
            child: _buildSideHandle(
              width: max(0.0, _width - 30.w),
              height: 20.h,
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.bottom,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),
          // Left Side
          Positioned(
            left: _left - 10.w,
            top: _top + 15.h,
            width: 20.w,
            height: max(0.0, _height - 30.h),
            child: _buildSideHandle(
              width: 20.w,
              height: max(0.0, _height - 30.h),
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.left,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),
          // Right Side
          Positioned(
            left: _left + _width - 10.w,
            top: _top + 15.h,
            width: 20.w,
            height: max(0.0, _height - 30.h),
            child: _buildSideHandle(
              width: 20.w,
              height: max(0.0, _height - 30.h),
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.right,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),

          // Draggable Corners (Handles)
          // Top-Left
          Positioned(
            left: _left - 15.w,
            top: _top - 15.h,
            child: _buildCornerHandle(
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.topLeft,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),
          // Top-Right
          Positioned(
            left: _left + _width - 15.w,
            top: _top - 15.h,
            child: _buildCornerHandle(
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.topRight,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),
          // Bottom-Left
          Positioned(
            left: _left - 15.w,
            top: _top + _height - 15.h,
            child: _buildCornerHandle(
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.bottomLeft,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),
          // Bottom-Right
          Positioned(
            left: _left + _width - 15.w,
            top: _top + _height - 15.h,
            child: _buildCornerHandle(
              onDrag: (dx, dy) {
                _resizeCropBox(
                  draggedHandle: _HandleType.bottomRight,
                  dx: dx,
                  dy: dy,
                  aspect: aspect,
                  isLocked: isLocked,
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCroppedResultPreview() {
    final double containerWidth = 335.w;
    final double containerHeight = 400.h;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        height: 240.h,
        width: double.infinity,
        color: const Color(0xFFF2F2F7),
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: _width,
            height: _height,
            child: ClipRect(
              child: Stack(
                children: [
                  Positioned(
                    left: -_left,
                    top: -_top,
                    width: containerWidth,
                    height: containerHeight,
                    child: widget.photo.imageUrl.startsWith('http')
                        ? Image.network(
                            widget.photo.imageUrl,
                            fit: BoxFit.cover,
                          )
                        : Image.file(
                            File(widget.photo.imageUrl),
                            fit: BoxFit.cover,
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(dialogContext).crop_photo_success_title,
                  style: TextStyle(
                    fontFamily: 'YuGothic',
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF19191A),
                  ),
                ),
                SizedBox(height: 16.h),
                _buildCroppedResultPreview(),
                SizedBox(height: 20.h),
                Text(
                  S.of(dialogContext).crop_photo_success_message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'YuGothic',
                    fontSize: 14.sp,
                    color: const Color(0xFF5B5B5F),
                  ),
                ),
                SizedBox(height: 24.h),
                GestureDetector(
                  onTap: () {
                    Navigator.popUntil(
                      dialogContext,
                      ModalRoute.withName(HomePage.routeName),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8D38FD),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                    child: Text(
                      'Back to Home',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'YuGothic',
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CropPhotoCubit, CropPhotoState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (_, generatedImageUrl) {
            _showSuccessDialog(context, generatedImageUrl);
          },
          error: (_, message) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: Colors.redAccent,
              ),
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final currentRatio = state.selectedRatio;
        final isLoading = state.maybeWhen(
          loading: (_) => true,
          orElse: () => false,
        );

        if (!_isInitialized || _lastRatio != currentRatio) {
          _initOrUpdateCropRectSync(currentRatio);
        }

        return Scaffold(
          backgroundColor: const Color(0xFFFFFFFF),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header (Back + Title)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: isLoading ? null : () => Navigator.pop(context),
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
                      Text(
                        S.of(context).crop_photo_title,
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF19191A),
                        ),
                      ),
                    ],
                  ),
                ),

                // Cropping Viewport Area
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: _buildCroppingViewport(currentRatio),
                    ),
                  ),
                ),

                // Scale Ratio Selector
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).crop_photo_select_scale,
                        style: TextStyle(
                          fontFamily: 'YuGothic',
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF19191A),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildRatioCard('1:1', '1:1', currentRatio),
                          _buildRatioCard('3:4', '3:4', currentRatio),
                          _buildRatioCard('9:16', '9:16', currentRatio),
                          _buildRatioCard('2:3', '2:3', currentRatio),
                        ],
                      ),
                    ],
                  ),
                ),

                // Generate CTA Button
                Padding(
                  padding: EdgeInsets.only(
                    left: 20.w,
                    right: 20.w,
                    bottom: 24.h,
                    top: 8.h,
                  ),
                  child: GestureDetector(
                    onTap: isLoading
                        ? null
                        : () {
                            context
                                .read<CropPhotoCubit>()
                                .generateCroppedPhoto(widget.photo.imageUrl);
                          },
                    child: Container(
                      height: 52.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: isLoading
                            ? const Color(0xFFAEAEB2)
                            : const Color(0xFF8D38FD),
                        borderRadius: BorderRadius.circular(100.r),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8D38FD).withValues(alpha: 0.2),
                            offset: const Offset(0, 4),
                            blurRadius: 8.r,
                          ),
                        ],
                      ),
                      child: Center(
                        child: isLoading
                            ? SizedBox(
                                width: 24.w,
                                height: 24.h,
                                child: const CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    Assets.icons.enhance,
                                    width: 18.w,
                                    height: 18.h,
                                    colorFilter: const ColorFilter.mode(
                                      Colors.white,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Text(
                                    S.of(context).crop_photo_generate,
                                    style: TextStyle(
                                      fontFamily: 'YuGothic',
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
