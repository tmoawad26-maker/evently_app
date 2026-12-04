import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/widgets/custom_elevated_button.dart';
import 'package:evently_app/features/auth/manager/auth_provider.dart';
import 'package:evently_app/features/profile/widgets/setting_profile_widget.dart';
import 'package:evently_app/features/providers/language_provider.dart';
import 'package:evently_app/features/providers/theme_provider.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class CustomProfileBody extends StatelessWidget {
  const CustomProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    var locale = AppLocalizations.of(context);
    var themeProvider = context.watch<ThemeProvider>();
    final localizedThemeMode = themeProvider.themeMode == ThemeMode.light
        ? locale!.light
        : locale!.dark;
    final isArabic = context.read<LanguageProvider>().isArabic;
    return Padding(
      padding: EdgeInsets.only(top: 32.0.r, left: 16.r, right: 16.r),
      child: Column(
        children: [
          SettingProfileWidget(
            label: isArabic ? locale.arabic : locale.english,
            onTap: context.read<LanguageProvider>().changeLanguage,
            settingData: isArabic ? locale.arabic : locale.english,
          ),
          SizedBox(height: 16.h),
          SettingProfileWidget(
            label: AppLocalizations.of(context)!.theme,
            settingData: localizedThemeMode,
            onTap: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
          Spacer(),
          ChangeNotifierProvider<AuthProvider>(
            create: (context) => AuthProvider(),
            child: Consumer<AuthProvider>(
              builder: (context, authProvider, child) {
                return CustomElevatedButton(
                  isLoading: authProvider.isLoading,
                  textButton: locale.logout,
                  onPressed: () => _logOut(authProvider, context),
                  backgroundButton: AppColors.logoutLight,
                );
              },
            ),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Future<void> _logOut(AuthProvider authProvider, BuildContext context) async {
    await authProvider.logOut();
    if (!context.mounted) return;
    if (authProvider.errorMessage.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage)),
      );
      return;
    }
    Navigator.pop(context);
  }
}
