import 'package:flutter/material.dart';
import 'package:oneupiq/screens/signupscreens/babypage_view/fifth_bar/pageone.dart';
import 'package:oneupiq/screens/signupscreens/babypage_view/fifth_bar/pagesecond.dart';
import 'package:oneupiq/screens/signupscreens/babypage_view/fifth_bar/pagethird.dart';
import 'package:oneupiq/screens/signupscreens/babypage_view/fifth_bar/pagefourth.dart';
import 'dart:io';

// ── Widget class (MISSING from your file) ──
class LastGroupPage extends StatefulWidget {
  final PageController controller;
  final Function(int) onSubPageChanged;
  final File? imagefile;
  final TextEditingController nameController;
  final TextEditingController dateController; // ← add
  final String gender;
  LastGroupPage({
    super.key,
    required this.controller,
    required this.onSubPageChanged,
    required this.nameController,
    this.imagefile,
    required this.dateController,
    required this.gender,
  });

  @override
  State<LastGroupPage> createState() => _LastGroupPageState();
}

// ── State class (already exists in your file) ──
class _LastGroupPageState extends State<LastGroupPage> {
  final PageController _subController = PageController();
  int _subPage = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onSubPageChanged(0);
    });
  }

  @override
  void dispose() {
    _subController.dispose();
    super.dispose();
  }

  void _nextSubPage() {
    if (_subPage < 3) {
      _subController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      // all sub pages done — go to next main page if any
      widget.controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: _subController,
      physics: const NeverScrollableScrollPhysics(),
      onPageChanged: (index) {
        setState(() => _subPage = index);
        widget.onSubPageChanged(index); // ← notify parent to update bar
      },
      children: [
        PageOne(controller: _subController),
        PageSecond(controller: _subController),
        PageThird(controller: _subController),
        PageFourth(
          controller: _subController,
          nameController: widget.nameController,
          imagefile: widget.imagefile,
          dateController: widget.dateController, // ← add
          gender: widget.gender,
        ),
      ],
    );
  }
}
