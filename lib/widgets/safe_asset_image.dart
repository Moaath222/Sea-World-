import 'package:flutter/material.dart';

class SafeAssetImage extends StatelessWidget {
  final String assetPath;
  final double? height;
  final String? heroTag;

  const SafeAssetImage({super.key, required this.assetPath, this.height, this.heroTag});

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        assetPath,
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          height: height ?? 200,
          width: double.infinity,
          color: Colors.grey.shade800,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.image_not_supported, color: Colors.white54, size: 48),
              SizedBox(height: 8),
              Text(
                'Image unavailable',
                style: TextStyle(color: Colors.white54, fontSize: 14),
              ),
            ],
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
