import 'package:flutter/material.dart';

import '../../../core/utils/app_colors.dart';
import '../../../core/utils/app_styles.dart';
class OptionButton extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final Widget child;

  const OptionButton({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mainColor = Theme.of(context).cardColor;


    final contentColor = isSelected
        ? AppColors.whiteColor
        : (isDark ? AppColors.whiteColor : AppColors.mainLightColor);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? mainColor
              : (isDark ? AppColors.darkInputColor : AppColors.whiteColor),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? mainColor
                : (isDark
                ? AppColors.strokeDarkColor
                : AppColors.mainLightColor),
          ),
        ),
        child: IconTheme(
          data: IconThemeData(color: contentColor),
          child: DefaultTextStyle(
            style: AppStyles.medium14White.copyWith(color: contentColor),
            child: child,
          ),
        ),
      ),
    );
  }
}