import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import "package:oneupiq/widgets/milestone_card.dart";
import 'package:oneupiq/models/milestone_child_data.dart';
import 'package:oneupiq/screens/loginscreens/loggedin/tabs/my_children/child_detail_screen.dart';

final List<MilestoneChildData> _children = [
  MilestoneChildData(
    name: 'Adrian',
    age: '24 months',
    imagePath: 'assets/images/adrian.png',
    totalMilestones: 120,
    completedMilestones: 110,
    category: 'Memory',
    categoryProgress: 18,
    categoryTotal: 23,
    badgeTitle: 'Curious Learner',
  ),
  MilestoneChildData(
    name: 'Colin',
    age: '20 months',
    imagePath: 'assets/images/colin.png',
    totalMilestones: 120,
    completedMilestones: 99,
    category: 'Memory',
    categoryProgress: 10,
    categoryTotal: 23,
    badgeTitle: 'Active Speaker',
  ),
  MilestoneChildData(
    name: 'Wesley',
    age: '24 months',
    imagePath: 'assets/images/wesley.png',
    totalMilestones: 120,
    completedMilestones: 70,
    category: 'Memory',
    categoryProgress: 10,
    categoryTotal: 23,
    badgeTitle: 'Active Speaker',
  ),
];

class MilestonesScreen extends StatelessWidget {
  const MilestonesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 8.h),

        // ── Title ──
        Text(
          'Milestones',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
        ),

        SizedBox(height: 16.h),

        // ── List ──
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: _children.length,
            separatorBuilder: (_, _) => SizedBox(height: 14.h),
            itemBuilder: (context, index) {
              return MilestoneCard(
                child: _children[index],
                onTap: () => {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChildDetailScreen(
                        childName: _children[index].name,
                        childImagePath: _children[index].imagePath,
                      ),
                    ),
                  ),
                },
              );
            },
          ),
        ),

        SizedBox(height: 16.h),
      ],
    );
  }
}
