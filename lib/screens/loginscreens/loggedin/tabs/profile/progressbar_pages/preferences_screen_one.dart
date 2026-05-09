import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/plain_container_card.dart';

class PreferencesScreenOne extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelect;
  final PageController controller;

  PreferencesScreenOne({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
    required this.controller,
  });

  final List<String> _options = const [
    'Still learning basic movements\n(crawling, standing, walking)',
    'Becoming independent (running,\nclimbing, speaking short sentences)',
    'School-ready (reading simple words,\nsocializing)',
    'Confident learner (good coordination,\nreading, and self-care)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Which age group best describes\nyour child's developmental\nstage?",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A1A2E),
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: 24.h),

                    ...List.generate(
                      _options.length,
                      (index) => Padding(
                        padding: EdgeInsets.only(bottom: 12.h),
                        child: SelectableOptionCard(
                          text: _options[index],
                          isSelected: selectedIndex == index,
                          onTap: () {
                            onSelect(index); // 👈 update from parent

                            controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.ease,
                            );
                          },
                        ),
                      ),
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
