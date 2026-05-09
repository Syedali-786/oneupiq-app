import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';

class AgePage extends StatefulWidget {
  final PageController controller;
  final TextEditingController nameController;
  final TextEditingController dateController;

  const AgePage({
    super.key,
    required this.controller,
    required this.nameController,
    required this.dateController, // ← add this
  });

  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {
  DateTime? _selectedDate;
  // ← remove local _dateController and its dispose

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 18),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF2F6EAA),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1A1A2E),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        widget.dateController.text = // ← widget.dateController
            '${picked.day.toString().padLeft(2, '0')}/'
            '${picked.month.toString().padLeft(2, '0')}/'
            '${picked.year}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25.h),

          ValueListenableBuilder(
            valueListenable: widget.nameController,
            builder: (context, value, child) {
              final name = widget.nameController.text.trim();
              return Text(
                "How old is ${name.isEmpty ? 'your baby' : name}?",
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
              );
            },
          ),

          SizedBox(height: 24.h),

          Text(
            'Date of Birth',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF1A1A2E),
            ),
          ),

          SizedBox(height: 8.h),

          CustomTextField(
            controller: widget.dateController, // ← widget.dateController
            hintText: 'Select Date',
            readOnly: true,
            onTap: _pickDate,
            suffixIcon: Padding(
              padding: EdgeInsets.all(12.r),
              child: Image.asset(
                "assets/images/calendar.png",
                height: 24.h,
                width: 24.w,
                color: Colors.grey.shade400,
              ),
            ),
          ),

          const Spacer(),

          PrimaryButton(
            text: 'Next',
            onPressed: () => widget.controller.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
            ),
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
