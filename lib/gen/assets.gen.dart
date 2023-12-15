/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// ignore_for_file: directives_ordering,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/car_parts.png
  AssetGenImage get carParts =>
      const AssetGenImage('assets/images/car_parts.png');

  /// File path: assets/images/cyarty.png
  AssetGenImage get cyarty => const AssetGenImage('assets/images/cyarty.png');

  /// File path: assets/images/cyarty2.png
  AssetGenImage get cyarty2 => const AssetGenImage('assets/images/cyarty2.png');

  /// File path: assets/images/cyarty_logo.png
  AssetGenImage get cyartyLogo =>
      const AssetGenImage('assets/images/cyarty_logo.png');

  /// File path: assets/images/drawer.png
  AssetGenImage get drawer => const AssetGenImage('assets/images/drawer.png');

  /// File path: assets/images/editnew.png
  AssetGenImage get editnew => const AssetGenImage('assets/images/editnew.png');

  /// File path: assets/images/editnew2.jpg
  AssetGenImage get editnew2 =>
      const AssetGenImage('assets/images/editnew2.jpg');

  /// File path: assets/images/iraq.png
  AssetGenImage get iraq => const AssetGenImage('assets/images/iraq.png');

  /// File path: assets/images/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/images/logo.png');

  /// File path: assets/images/logo2.png
  AssetGenImage get logo2 => const AssetGenImage('assets/images/logo2.png');

  /// File path: assets/images/spare-parts.png
  AssetGenImage get spareParts =>
      const AssetGenImage('assets/images/spare-parts.png');

  /// File path: assets/images/user.png
  AssetGenImage get user => const AssetGenImage('assets/images/user.png');
}

class Assets {
  Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage extends AssetImage {
  const AssetGenImage(String assetName) : super(assetName);

  Image image({
    Key? key,
    ImageFrameBuilder? frameBuilder,
    ImageLoadingBuilder? loadingBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? width,
    double? height,
    Color? color,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    FilterQuality filterQuality = FilterQuality.low,
  }) {
    return Image(
      key: key,
      image: this,
      frameBuilder: frameBuilder,
      loadingBuilder: loadingBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      width: width,
      height: height,
      color: color,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      filterQuality: filterQuality,
    );
  }

  String get path => assetName;
}
