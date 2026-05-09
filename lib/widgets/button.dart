import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimaryButton extends StatelessWidget {
  final String? text;
  final Widget? child;
  final String? imagePath;
  final double? imageSize;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;
  final double borderWidth;
  final double? width;
  final double? height;
  final double textSize;
  final FontWeight textWeight; // 🔥 NEW
  final double paddingTop;
  final double paddingBottom;
  final double paddingLeft;
  final double paddingRight;
  final double borderRadius;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double iconSpacing;
  final MainAxisAlignment alignment;
  final TextAlign textAlign;
  final bool showArrow;

  const PrimaryButton({
    super.key,
    this.text,
    this.child,
    this.imagePath,
    this.imageSize = 34,
    required this.onPressed,
    this.backgroundColor = const Color(0xFF2F6EAA),
    this.textColor = Colors.white,
    this.borderColor = const Color(0xFF2F6EAA),
    this.borderWidth = 1.5,
    this.width,
    this.height,
    this.textSize = 16,
    this.textWeight = FontWeight.w600, // 🔥 Defaulted to w600
    this.paddingTop = 0,
    this.paddingBottom = 0,
    this.paddingLeft = 0,
    this.paddingRight = 0,
    this.borderRadius = 50,
    this.prefixIcon,
    this.suffixIcon,
    this.iconSpacing = 8,
    this.alignment = MainAxisAlignment.center,
    this.textAlign = TextAlign.center,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget content;

    // ── Arrow widget ──
    final arrowIcon = showArrow
        ? Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 20.sp)
        : null;

    if (child != null) {
      content = child!;
    } else if (imagePath != null) {
      content = Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          CircleAvatar(
            radius: (imageSize! / 2).r,
            backgroundImage: AssetImage(imagePath!),
          ),
          SizedBox(width: iconSpacing.w),
          Text(
            text ?? '',
            style: TextStyle(
              fontSize: textSize.sp,
              fontWeight: textWeight, // 🔥 Updated
              color: textColor,
            ),
          ),
          if (suffixIcon != null) ...[
            SizedBox(width: iconSpacing.w),
            suffixIcon!,
          ],
          if (arrowIcon != null) ...[
            const Expanded(child: SizedBox()),
            arrowIcon,
          ],
        ],
      );
    } else {
      content = Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: arrowIcon != null
            ? MainAxisAlignment.start
            : alignment,
        children: [
          if (prefixIcon != null) ...[
            prefixIcon!,
            SizedBox(width: iconSpacing.w),
          ],
          Text(
            text ?? '',
            textAlign: textAlign,
            style: TextStyle(
              fontSize: textSize.sp,
              fontWeight: textWeight, // 🔥 Updated
              color: textColor,
            ),
          ),
          if (suffixIcon != null) ...[
            SizedBox(width: iconSpacing.w),
            suffixIcon!,
          ],
          if (arrowIcon != null) ...[
            const Expanded(child: SizedBox()),
            arrowIcon,
          ],
        ],
      );
    }

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 48.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          padding: EdgeInsets.only(
            top: paddingTop.h,
            bottom: paddingBottom.h,
            left: paddingLeft.w,
            right: paddingRight.w,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.r),
            side: BorderSide(color: borderColor, width: borderWidth),
          ),
        ),
        child: content,
      ),
    );
  }
}
