import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'shimmer_loader.dart';

class AdCachedImage extends StatelessWidget {
  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const AdCachedImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final child = url != null && url!.isNotEmpty
        ? CachedNetworkImage(
            imageUrl: url!,
            width: width,
            height: height,
            fit: fit,
            placeholder: (context, url) => ShimmerLoader(
              width: width,
              height: height,
            ),
            errorWidget: (context, url, error) => Container(
              width: width,
              height: height,
              color: AppColors.surfaceContainerDark,
              child: const Icon(
                Icons.broken_image_outlined,
                color: AppColors.onSurfaceVariant,
                size: 32,
              ),
            ),
          )
        : Container(
            width: width,
            height: height,
            color: AppColors.surfaceContainerDark,
            child: const Icon(
              Icons.image_outlined,
              color: AppColors.onSurfaceVariant,
              size: 32,
            ),
          );

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return child;
  }
}
