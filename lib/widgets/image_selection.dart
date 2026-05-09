import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final Color? color;
  final BoxFit fit;
  final double? scale;
  final double? radius;
  final VoidCallback? onPressed; // 👈 NEW

  const AppImage(
    this.path, {
    super.key,
    this.width,
    this.height,
    this.color,
    this.fit = BoxFit.contain,
    this.scale,
    this.radius,
    this.onPressed,
  });

  @override
  @override
  Widget build(BuildContext context) {
    Widget image = Image.asset(path, color: color, fit: fit, scale: scale);

    // ── Enforce size with SizedBox ──
    if (width != null || height != null) {
      image = SizedBox(
        width: width != null ? width!.w : null,
        height: height != null ? height!.h : null,
        child: image,
      );
    }

    // ── Apply radius ──
    if (radius != null) {
      image = ClipRRect(
        borderRadius: BorderRadius.circular(radius!.r),
        child: image,
      );
    }

    // ── If clickable ──
    if (onPressed != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius != null
              ? BorderRadius.circular(radius!.r)
              : null,
          child: image,
        ),
      );
    }

    return image;
  }
}
