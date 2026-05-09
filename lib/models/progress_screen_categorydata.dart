import 'package:flutter/material.dart';

class CategoryItem {
  final String label;
  final String iconPath;
  final double progress;
  final Color color;

  const CategoryItem({
    required this.label,
    required this.iconPath,
    required this.progress,
    required this.color,
  });
}
