import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/assets.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var user = FirebaseAuth.instance.currentUser!;
    return Row(
      children: [
        Container(
          width: 116.w,
          height: 116.h,
          decoration: BoxDecoration(
            color: AppColors.onPrimaryLight,
            image: DecorationImage(
              image: AssetImage(Assets.imagesRouteLogo),
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(100.r),
              topRight: Radius.circular(100.r),
              bottomLeft: Radius.circular(100.r),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                  user.displayName ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.headlineLarge
              ),
              SizedBox(height: 8.h),
              Text(
                user.email ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium
              ),
            ],
          ),
        ),
      ],
    );
  }
}
