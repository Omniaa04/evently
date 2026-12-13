import 'package:flutter/material.dart';

import '../../../../../core/utils/app_styles.dart';
import '../../../../../core/utils/size_utils.dart';

class TabItemWidget extends StatelessWidget {
  final bool isSelected;
  final String eventName;
  final Widget? icon; // اختيارية: مثلاً Icon(Icons.cake_outlined)

  const TabItemWidget({
    super.key,
    required this.isSelected,
    required this.eventName,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isSelected
            ? Theme.of(context).cardColor
            : Theme.of(context).highlightColor,
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: width * 0.015,
        children: [
          if (icon != null)
          // IconTheme بيلوّن أي Icon جواه من غير ما تكتبي color
            IconTheme(
              data: IconThemeData(
                size: 20,
                color: isSelected ? Colors.white : Theme.of(context).cardColor,
              ),
              child: icon!,
            ),
          Text(
            eventName,
            style: isSelected
                ? AppStyles.medium16White
                : Theme.of(context).textTheme.headlineMedium,
          ),
        ],
      ),
    );
  }
}