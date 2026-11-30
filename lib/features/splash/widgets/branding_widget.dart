import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/assets.dart';
import 'package:evently_app/core/utils/app_text_styles.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandingWidget extends StatelessWidget {
  const BrandingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(Assets.imagesRouteLight),
        SizedBox(height: 8.h),
        Text(
          AppLocalizations.of(context)!.supervisor,
          style: AppTextStyles.textStyle14Regular.copyWith(
            color: AppColors.onSurfaceLight,
          ),
        ),
      ],
    );
  }
}
