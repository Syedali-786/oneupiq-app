import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/image_avatar.dart';

class PhotoPage extends StatefulWidget {
  final PageController controller;
  final TextEditingController nameController;
  final Function(File?) onImageSelected; // ← receives name
  const PhotoPage({
    super.key,
    required this.controller,
    required this.nameController,
    required this.onImageSelected,
  });

  @override
  State<PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<PhotoPage> {
  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _selectedImage = File(picked.path));
      widget.onImageSelected(_selectedImage);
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

          // ── Name displayed dynamically ──
          ValueListenableBuilder(
            valueListenable: widget.nameController, // ← listens to name changes
            builder: (context, value, child) {
              final name = widget.nameController.text.trim();
              return Text(
                "How Does ${name.isEmpty ? 'your baby' : name} look like?",
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w600),
              );
            },
          ),

          SizedBox(height: 40.h),

          // ── Image Picker ──
          Center(
            child: ImagePickerAvatar(image: _selectedImage, onTap: _pickImage),
          ),

          SizedBox(height: 12.h),

          Center(
            child: Text(
              'Click to add a picture',
              style: TextStyle(fontSize: 13.sp, color: const Color(0xFF747474)),
            ),
          ),

          const Spacer(),

          PrimaryButton(
            text: "Next",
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
