import 'package:evently_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTitleField extends StatelessWidget {
  const CustomTitleField({
    super.key,
    required this.title,
    required this.hintText,
    required this.height,
    this.controller,
    this.keyboardType,
    this.validator,
  });

  final String title;
  final String hintText;
  final double height;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        SizedBox(
          height: height.h,
          child: TextFormField(
            controller: controller,
            validator: validator,
            keyboardType: keyboardType,
            expands: true,
            maxLines: null,
            textAlignVertical: TextAlignVertical.top,
            style: theme.textTheme.bodyLarge?.copyWith(fontSize: 16.sp),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                color: AppColors.authMutedLight,
                fontSize: 16.sp,
              ),
              filled: true,
              fillColor: theme.colorScheme.surface,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 16.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22.r),
                borderSide: const BorderSide(color: AppColors.authInputBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22.r),
                borderSide: const BorderSide(color: AppColors.authInputBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22.r),
                borderSide: BorderSide(color: theme.colorScheme.primary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
