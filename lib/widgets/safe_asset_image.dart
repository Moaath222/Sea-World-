import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SafeAssetImage extends StatelessWidget {
  final String assetPath;
  final double? height;
  final String? heroTag;

  const SafeAssetImage({super.key, required this.assetPath, this.height, this.heroTag});

  @override
  Widget build(BuildContext context) {
    final image = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cyan.withValues(alpha: 0.25)),
        boxShadow: [
          BoxShadow(
            color: AppColors.cyan.withValues(alpha: 0.12),
            blurRadius: 24,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: AppColors.abyss.withValues(alpha: 0.5),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19),
        child: Image.asset(
          assetPath,
          width: double.infinity,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            height: height ?? 200,
            width: double.infinity,
            color: AppColors.oceanMid,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.image_not_supported, color: AppColors.textFaint, size: 48),
                SizedBox(height: 8),
                Text(
                  'Image unavailable',
                  style: TextStyle(color: AppColors.textFaint, fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (heroTag != null) {
      return Hero(tag: heroTag!, child: image);
    }
    return image;
  }
}
