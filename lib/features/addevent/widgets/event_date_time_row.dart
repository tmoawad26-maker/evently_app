import 'package:evently_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventDateTimeRow extends StatelessWidget {
  const EventDateTimeRow({
    super.key,
    required this.icon,
    required this.title,
    required this.actionLabel,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Icon(icon, size: 36.r, color: theme.colorScheme.primary),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Text(
              actionLabel,
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppColors.primaryLight,
                fontSize: 18.sp,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.primaryLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
