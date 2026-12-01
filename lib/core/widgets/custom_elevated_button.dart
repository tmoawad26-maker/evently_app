import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.textButton,
    this.backgroundButton,
    required this.onPressed,
    required this.isLoading,
  });
  final String textButton;
  final Color? backgroundButton;
  final VoidCallback onPressed;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundButton ?? AppColors.primaryLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          minimumSize: Size.fromHeight(55.h),
        ),
        child: isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.onPrimaryLight,
                ),
              )
            : Text(
                textButton,
                style: AppTextStyles.textStyle20.copyWith(
                  color: AppColors.onPrimaryLight,
                ),
              ),
      ),
    );
  }
}
