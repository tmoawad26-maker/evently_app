import 'package:evently_app/core/utils/app_colors.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastUtils {
  static void showToast({required String message, required bool isError}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: isError ? AppColors.errorColor : AppColors.successColor,
      textColor: AppColors.onPrimaryLight,
      fontSize: 16.0,
    );
  }
}
