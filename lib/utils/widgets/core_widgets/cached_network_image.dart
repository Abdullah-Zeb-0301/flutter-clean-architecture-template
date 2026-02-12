import 'package:cached_network_image/cached_network_image.dart';
import 'package:muebly/exports.dart';
import 'package:shimmer/shimmer.dart';

class MueblyCachedImageWidget extends StatelessWidget {
  const MueblyCachedImageWidget({  
    required this.imageUrl,
    this.placeHolder = AssetPaths.splashLogo,
    super.key,
    this.width,
    this.height,
    this.borderRadius = 0.0,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.errorWidget,
  });

  final String? imageUrl;
  final double? width;
  final double? height;
  final String placeHolder;
  final double borderRadius;
  final BoxFit fit;
  final Alignment alignment;

  /// Custom widget to show when image fails to load or imageUrl is null/empty
  final Widget? errorWidget;

  @override
  Widget build(BuildContext context) {
    // If imageUrl is null or empty, show error widget or placeholder
    if (imageUrl == null || imageUrl!.isEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child:
            errorWidget ??
            Image.asset(
              placeHolder,
              width: width,
              height: height,
              fit: fit,
            ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: CachedNetworkImage(
        alignment: alignment,
        imageUrl: imageUrl!,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: Colors.grey,
          highlightColor: Colors.grey,
          child: Container(
            width: width,
            height: height,
            color: Colors.grey,
          ),
        ),
        errorWidget: (context, url, error) =>
            errorWidget ??
            Image.asset(
              placeHolder,
              width: width,
              height: height,
              fit: fit,
            ),
      ),
    );
  }
}
