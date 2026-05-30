import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';

/// EduTrack branding logo — graduation cap in a light blue circle (matches app icon).
class EduTrackLogo extends StatelessWidget {
  const EduTrackLogo({
    super.key,
    this.size = 72,
    this.iconSize,
    this.showLabel = false,
  });

  final double size;
  final double? iconSize;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final capSize = iconSize ?? size * 0.55;

    final logo = Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.school_rounded,
        size: capSize,
        color: AppColors.primary,
      ),
    );

    if (!showLabel) return logo;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        logo,
        SizedBox(height: size * 0.22),
        const Text(
          'EduTrack',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Grades & Task Manager',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
