import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final String? label;
  final String? hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final double? textSize;
  final FontWeight? textWeight;
  final double? hintTextSize;
  final FontWeight? hintTextWeight;
  final Color? hintTextColor;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final bool isPassword;
  final bool showEyeIcon;
  final bool readOnly;
  final bool enabled;
  final int maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTap;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? prefixImagePath;
  final String? suffixImagePath;
  final double? prefixImageSize;
  final double? suffixImageSize;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final EdgeInsetsGeometry? contentPadding;
  final Color? fillColor;
  final String? prefixText;
  final double? borderRadius;
  final double? width;
  final double? height;

  const CustomTextField({
    super.key,
    this.label,
    this.hintText,
    this.textSize,
    this.textWeight,
    this.hintTextSize,
    this.hintTextWeight,
    this.hintTextColor,
    this.controller,
    this.focusNode,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.isPassword = false,
    this.showEyeIcon = true,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
    this.maxLength,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixImagePath,
    this.suffixImagePath,
    this.prefixImageSize,
    this.suffixImageSize,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.contentPadding,
    this.fillColor,
    this.prefixText,
    this.borderRadius,
    this.width,
    this.height,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width?.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.label != null) ...[
            Text(
              widget.label!,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1A1A2E),
              ),
            ),
            SizedBox(height: 8.h),
          ],
          TextFormField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            obscureText: widget.isPassword ? _obscureText : false,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
            maxLines: widget.isPassword ? 1 : widget.maxLines,
            maxLength: widget.maxLength,
            validator: widget.validator,
            autovalidateMode: widget.validator != null
                ? AutovalidateMode.onUserInteraction
                : null,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onFieldSubmitted,
            onTap: widget.onTap,
            inputFormatters: widget.inputFormatters,
            textCapitalization: widget.textCapitalization,
            enableSuggestions: false,

            style: TextStyle(
              fontSize: (widget.textSize ?? 14).sp,
              fontWeight: widget.textWeight ?? FontWeight.w400,
              color: const Color(0xFF1A1A2E),
            ),
            decoration: InputDecoration(
              hintText: widget.hintText,
              prefixText: widget.prefixText,
              hintStyle: TextStyle(
                fontSize: (widget.hintTextSize ?? 14).sp,
                fontWeight: widget.hintTextWeight ?? FontWeight.w400,
                color: widget.hintTextColor ?? Colors.grey.shade400,
              ),
              prefixIcon: widget.prefixImagePath != null
                  ? Container(
                      padding: EdgeInsets.all(12.w),
                      child: Image.asset(
                        widget.prefixImagePath!,
                        width: (widget.prefixImageSize ?? 20).w,
                        height: (widget.prefixImageSize ?? 20).w,
                        fit: BoxFit.contain,
                      ),
                    )
                  : widget.prefixIcon,
              suffixIcon: (widget.isPassword && widget.showEyeIcon)
                  ? GestureDetector(
                      onTap: () => setState(() => _obscureText = !_obscureText),
                      child: Icon(
                        _obscureText
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey.shade400,
                        size: 20.sp,
                      ),
                    )
                  : (widget.suffixImagePath != null
                        ? Container(
                            padding: EdgeInsets.all(12.w),
                            child: Image.asset(
                              widget.suffixImagePath!,
                              width: (widget.suffixImageSize ?? 20).w,
                              height: (widget.suffixImageSize ?? 20).w,
                              fit: BoxFit.contain,
                            ),
                          )
                        : widget.suffixIcon),
              filled: true,
              fillColor: widget.fillColor ?? Colors.white,
              // If height was passed, we use contentPadding to simulate that height
              contentPadding:
                  widget.contentPadding ??
                  EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: widget.height != null
                        ? (widget.height! / 4).h
                        : 14.h,
                  ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12).r,
                ),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12).r,
                ),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12).r,
                ),
                borderSide: const BorderSide(color: Colors.blue, width: 1.0),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12).r,
                ),
                borderSide: const BorderSide(
                  color: Colors.redAccent,
                  width: 1.5,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12).r,
                ),
                borderSide: const BorderSide(
                  color: Colors.redAccent,
                  width: 1.5,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12).r,
                ),
                borderSide: BorderSide.none,
              ),
              counterText: '',
            ),
          ),
        ],
      ),
    );
  }
}
