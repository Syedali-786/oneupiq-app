import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SegmentedProgressBar extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final int subSteps;
  final int currentSubStep;
  final double height;
  final double spacing;

  const SegmentedProgressBar({
    super.key,
    required this.totalSteps,
    required this.currentStep,
    this.subSteps = 1,
    this.currentSubStep = 0,
    required this.height,
    required this.spacing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        // fully filled bars
        if (index < currentStep - 1) {
          return _buildBar(context, 1.0, index);
        }

        if (index == currentStep - 1) {
          final fill = subSteps > 1 ? (currentSubStep + 1) / subSteps : 1.0;
          return _buildBar(context, fill, index);
        }

        // empty bars
        return _buildBar(context, 0.0, index);
      }),
    );
  }

  Widget _buildBar(BuildContext context, double fillRatio, int index) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(right: index < totalSteps - 1 ? spacing : 0),
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: FractionallySizedBox(
          widthFactor: fillRatio,
          alignment: Alignment.centerLeft,
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF2F6EAA),
              borderRadius: BorderRadius.circular(10.r),
            ),
          ),
        ),
      ),
    );
  }
}
