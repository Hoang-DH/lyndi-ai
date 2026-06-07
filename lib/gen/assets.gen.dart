// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// File path: assets/fonts/yu-gothic-bold.ttf
  String get yuGothicBold => 'assets/fonts/yu-gothic-bold.ttf';

  /// File path: assets/fonts/yu-gothic-light.ttf
  String get yuGothicLight => 'assets/fonts/yu-gothic-light.ttf';

  /// File path: assets/fonts/yu-gothic-medium.ttf
  String get yuGothicMedium => 'assets/fonts/yu-gothic-medium.ttf';

  /// File path: assets/fonts/yu-gothic-regular.ttf
  String get yuGothicRegular => 'assets/fonts/yu-gothic-regular.ttf';

  /// List of all assets
  List<String> get values => [
    yuGothicBold,
    yuGothicLight,
    yuGothicMedium,
    yuGothicRegular,
  ];
}

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/ai_background.svg
  String get aiBackground => 'assets/icons/ai_background.svg';

  /// File path: assets/icons/ai_prompt.svg
  String get aiPrompt => 'assets/icons/ai_prompt.svg';

  /// File path: assets/icons/ai_prompt_tab.svg
  String get aiPromptTab => 'assets/icons/ai_prompt_tab.svg';

  /// File path: assets/icons/arrow_down.svg
  String get arrowDown => 'assets/icons/arrow_down.svg';

  /// File path: assets/icons/arrow_up.svg
  String get arrowUp => 'assets/icons/arrow_up.svg';

  /// File path: assets/icons/back.svg
  String get back => 'assets/icons/back.svg';

  /// File path: assets/icons/diamond.svg
  String get diamond => 'assets/icons/diamond.svg';

  /// File path: assets/icons/enhance.svg
  String get enhance => 'assets/icons/enhance.svg';

  /// File path: assets/icons/expand.svg
  String get expand => 'assets/icons/expand.svg';

  /// File path: assets/icons/flip.svg
  String get flip => 'assets/icons/flip.svg';

  /// File path: assets/icons/gallery.svg
  String get gallery => 'assets/icons/gallery.svg';

  /// File path: assets/icons/gallery_empty.svg
  String get galleryEmpty => 'assets/icons/gallery_empty.svg';

  /// File path: assets/icons/home.svg
  String get home => 'assets/icons/home.svg';

  /// File path: assets/icons/home_black_24dp.svg
  String get homeBlack24dp => 'assets/icons/home_black_24dp.svg';

  /// File path: assets/icons/ic_arrow_left.svg
  String get icArrowLeft => 'assets/icons/ic_arrow_left.svg';

  /// File path: assets/icons/ic_arrow_right.svg
  String get icArrowRight => 'assets/icons/ic_arrow_right.svg';

  /// File path: assets/icons/ic_checked_circle_outline.svg
  String get icCheckedCircleOutline =>
      'assets/icons/ic_checked_circle_outline.svg';

  /// File path: assets/icons/ic_danger_circle.svg
  String get icDangerCircle => 'assets/icons/ic_danger_circle.svg';

  /// File path: assets/icons/menu.svg
  String get menu => 'assets/icons/menu.svg';

  /// File path: assets/icons/remove.svg
  String get remove => 'assets/icons/remove.svg';

  /// File path: assets/icons/retake.svg
  String get retake => 'assets/icons/retake.svg';

  /// File path: assets/icons/video_gen.svg
  String get videoGen => 'assets/icons/video_gen.svg';

  /// List of all assets
  List<String> get values => [
    aiBackground,
    aiPrompt,
    aiPromptTab,
    arrowDown,
    arrowUp,
    back,
    diamond,
    enhance,
    expand,
    flip,
    gallery,
    galleryEmpty,
    home,
    homeBlack24dp,
    icArrowLeft,
    icArrowRight,
    icCheckedCircleOutline,
    icDangerCircle,
    menu,
    remove,
    retake,
    videoGen,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/adaptive_icon_app.png
  AssetGenImage get adaptiveIconApp =>
      const AssetGenImage('assets/images/adaptive_icon_app.png');

  /// File path: assets/images/ic_logo_splash.png
  AssetGenImage get icLogoSplash =>
      const AssetGenImage('assets/images/ic_logo_splash.png');

  /// File path: assets/images/icon_app.png
  AssetGenImage get iconApp =>
      const AssetGenImage('assets/images/icon_app.png');

  /// List of all assets
  List<AssetGenImage> get values => [adaptiveIconApp, icLogoSplash, iconApp];
}

class Assets {
  const Assets._();

  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
