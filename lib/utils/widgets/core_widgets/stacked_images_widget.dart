import 'package:muebly/exports.dart';

/// A reusable stacked images widget that displays network image URLs
class MueblyStackedImages extends StatelessWidget {
  const MueblyStackedImages({
    required this.images,
    required this.size,
    required this.maxImages,
    this.showCountBadge = true,
    super.key,
  });

  /// List of image URLs
  final List<String> images;

  /// Size of each avatar circle
  final double size;

  /// Maximum number of avatars to display before showing overflow count
  final int maxImages;

  /// Whether to show the +N count badge when there are more images
  final bool showCountBadge;

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) {
      return const SizedBox.shrink();
    }

    final displayCount = images.take(maxImages).length;
    final hasOverflow = images.length > maxImages && showCountBadge;

    // Calculate total width of stacked images
    final overlap = size * 0.4;
    final totalWidth = hasOverflow
        ? (maxImages * overlap) + size
        : displayCount > 0
        ? ((displayCount - 1) * overlap) + size
        : size;

    return Align(
      child: SizedBox(
        width: totalWidth,
        height: size,
        child: Stack(
          children: [
            for (int i = 0; i < displayCount; i++)
              Positioned(
                left: i * overlap,
                child: _buildAvatar(images[i]),
              ),
            if (hasOverflow)
              Positioned(
                left: maxImages * overlap,
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    border: Border.all(
                      color: Colors.white,
                      width: 1.33,
                    ),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '+${images.length - maxImages}',
                    style: context.l3.copyWith(
                      fontSize: size * 0.4,
                      color: Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(String imageUrl) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.blue,
        border: Border.all(
          color: Colors.white,
          width: 1.33,
        ),
      ),
      child: ClipOval(
        child: MueblyCachedImageWidget(
          imageUrl: imageUrl,
          width: size,
          height: size,
        ),
      ),
    );
  }
}
