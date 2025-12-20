import 'package:flutter/material.dart';
import '../utils/assets_paths.dart';

class ScreenBackground extends StatelessWidget {
  const ScreenBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Image.network(
          AssetPaths.backgroundUrl,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,

          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(child: CircularProgressIndicator());
          },

          errorBuilder: (context, error, stackTrace) {
            return Container(color: Colors.grey.shade200);
          },
        ),
        SafeArea(child: child),
      ],
    );
  }
}