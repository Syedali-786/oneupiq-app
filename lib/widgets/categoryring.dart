import 'package:oneupiq/widgets/ringpainter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/models/categorydata.dart';

class CategoryRing extends StatelessWidget {
  final CategoryData data;
  const CategoryRing({required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 60.w,
          height: 60.h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(60.w, 60.h),
                painter: RingPainter(
                  progress: data.progress,
                  color: data.color,
                ),
              ),
              Text(
                '${(data.progress * 100).toInt()}%',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          data.label,
          style: TextStyle(fontSize: 11.sp, color: const Color(0xFF747474)),
        ),
      ],
    );
  }
}
