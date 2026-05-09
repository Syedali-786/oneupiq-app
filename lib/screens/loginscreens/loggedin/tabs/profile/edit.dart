import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oneupiq/widgets/button.dart';
import 'package:oneupiq/widgets/textfield_widget.dart';
import 'package:oneupiq/screens/signupscreens/babyparents.dart';

class EditProfileScreen extends StatefulWidget {
  final String userName;
  final File? userImage;

  const EditProfileScreen({super.key, this.userName = '', this.userImage});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  File? _selectedImage;
  int _selectedRole = 0; // 0 = Mom, 1 = Dad

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.userName);
    _selectedImage = widget.userImage;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _selectedImage = File(picked.path));
    }
  }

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
                    'Edit Details',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(width: 40.w),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            // ── Scrollable Body ──
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Avatar with Camera Button ──
                    Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 52.r,
                            backgroundColor: const Color(0xFFD9E6F5),
                            backgroundImage: _selectedImage != null
                                ? FileImage(_selectedImage!)
                                : null,
                            child: _selectedImage == null
                                ? Icon(
                                    Icons.person,
                                    size: 50.sp,
                                    color: const Color(0xFF2F6EAA),
                                  )
                                : null,
                          ),

                          // ── Camera Icon ──
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Container(
                                width: 28.w,
                                height: 28.h,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF2F6EAA),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.camera_alt,
                                  size: 16.sp,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 28.h),

                    // ── Full Name Field ──
                    CustomTextField(
                      label: 'Full Name',
                      hintText: 'Enter full Name',
                      controller: _nameController,
                      prefixIcon: Icon(
                        Icons.person_outline,
                        color: Colors.grey.shade400,
                        size: 20.sp,
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // ── Who's going to use this account ──
                    Text(
                      "Who's going to use this account?",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF1A1A2E),
                      ),
                    ),

                    SizedBox(height: 14.h),

                    // ── Mom Option ──
                    PrimaryButton(
                      text: 'Mom',
                      imagePath: 'assets/images/mom 1.png',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BabysParents(),
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 10.h),

                    // ── Dad Option ──
                    _RoleCard(
                      label: 'Dad',
                      imagePath: 'assets/images/father 1.png',
                      isSelected: _selectedRole == 1,
                      onTap: () => setState(() => _selectedRole = 1),
                    ),

                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ),

            // ── Save Changes Button ──
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
              child: PrimaryButton(
                text: 'Save Changes',
                onPressed: () {
                  // TODO: Handle save
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ────────────────────────────────────────────────
// ── Role Card ──
// ────────────────────────────────────────────────
class _RoleCard extends StatelessWidget {
  final String label;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.label,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isSelected ? const Color(0xFF2F6EAA) : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Image.asset(imagePath, width: 36.w, height: 36.h),
            SizedBox(width: 14.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF1A1A2E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
