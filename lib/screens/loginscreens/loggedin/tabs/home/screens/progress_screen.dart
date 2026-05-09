import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/widgets/image_selection.dart";
import "package:oneupiq/widgets/milestone_card_x_name_image.dart";
import "package:oneupiq/widgets/vertical_dash_divider.dart";
import "package:oneupiq/models/milestone_no_name_data.dart";
import "package:oneupiq/models/progress_screen_categorydata.dart";

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12.h),

            // ── App Bar ──
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    'Progress',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(width: 40.w), // balance back button
                ],
              ),
            ),

            SizedBox(height: 8.h),

            // ── Scrollable Body ──
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Overall Progress Card ──
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── Overall Progress + Ring ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Overall Progress',
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    '45%',
                                    style: TextStyle(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF2F6EAA),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: 50.w,
                                height: 50.h,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CircularProgressIndicator(
                                      value: 0.45,
                                      strokeWidth: 4,
                                      backgroundColor: Colors.grey.shade200,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                            Color(0xFF2F6EAA),
                                          ),
                                    ),
                                    AppImage(
                                      "assets/images/kid.png",
                                      width: 50.w,
                                      height: 50.h,
                                      radius: 100.r,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20.h),

                          // ── Category Progress Bars ──
                          ..._categories.map(
                            (cat) => Padding(
                              padding: EdgeInsets.only(bottom: 14.h),
                              child: _CategoryProgressRow(category: cat),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // ── Milestones Label ──
                    Text(
                      'Milestones',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF747474),
                      ),
                    ),

                    SizedBox(height: 12.h),

                    // ── Milestone Items ──
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _milestones.length,
                      separatorBuilder: (_, __) => DashedDivider(),
                      itemBuilder: (context, index) {
                        return MilestoneItem(milestone: _milestones[index]);
                      },
                    ),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryProgressRow extends StatelessWidget {
  final CategoryItem category;
  const _CategoryProgressRow({required this.category});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // ── Icon ──
        Image.asset(category.iconPath, width: 24.w, height: 24.h),

        SizedBox(width: 10.w),

        // ── Label ──
        SizedBox(
          width: 80.w,
          child: Text(
            category.label,
            style: TextStyle(fontSize: 14.sp, color: const Color(0xFF1A1A2E)),
          ),
        ),
        Expanded(child: SizedBox()),
        // ── Progress Bar ──
        SizedBox(
          width: 75.w,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: category.progress,
              minHeight: 5.h,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(category.color),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          '${(category.progress * 100).toInt()}%',
          style: TextStyle(fontSize: 12.sp, color: const Color(0xFF747474)),
        ),
      ],
    );
  }
}

const List<CategoryItem> _categories = [
  CategoryItem(
    label: 'Language',
    iconPath: 'assets/images/language.png',
    progress: 0.20,
    color: Color(0xFF5994F4),
  ),
  CategoryItem(
    label: 'Reasoning',
    iconPath: 'assets/images/reasoning.png',
    progress: 0.20,
    color: Color(0xFFF459B3),
  ),
  CategoryItem(
    label: 'Memory',
    iconPath: 'assets/images/memory.png',
    progress: 0.20,
    color: Color(0xFF4CD964),
  ),
  CategoryItem(
    label: 'Movement',
    iconPath: 'assets/images/movement.png',
    progress: 0.20,
    color: Color(0xFF9747FF),
  ),
];

const List<MilestoneData> _milestones = [
  MilestoneData(
    category: 'Reasoning',
    completed: 23,
    total: 23,
    badgeTitle: 'Curious Learner',
  ),
  MilestoneData(
    category: 'Memory',
    completed: 23,
    total: 23,
    badgeTitle: 'Curious Learner',
  ),
];
