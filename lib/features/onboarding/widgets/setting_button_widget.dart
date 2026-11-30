import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingButtonWidget extends StatelessWidget {
  const SettingButtonWidget({
    super.key,
    required this.onPressed,
    required this.buttonBackgroundColor,
    required this.textColor,
    this.textButton,
    this.icon,
    this.tooltip,
  }) : assert(textButton != null || icon != null);

  final VoidCallback onPressed;
  final Color buttonBackgroundColor;
  final Color textColor;
  final String? textButton;
  final IconData? icon;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final child = textButton != null
        ? Text(textButton!, style: TextStyle(color: textColor))
        : Icon(icon, color: textColor, size: 20.sp);

    return SizedBox(
      height: 40.h,
      child: Material(
        color: buttonBackgroundColor,
        borderRadius: BorderRadius.circular(10.r),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(10.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Center(
              child: tooltip == null ? child : Tooltip(message: tooltip!, child: child),
            ),
          ),
        ),
      ),
    );
  }
}
