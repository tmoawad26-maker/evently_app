import 'package:evently_app/core/helpers/switch_language.dart';
import 'package:evently_app/core/helpers/toggle_theme.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/assets.dart';
import 'package:evently_app/features/providers/language_provider.dart';
import 'package:evently_app/features/providers/theme_provider.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.theme,
    required this.user,
    required this.themeProvider,
  });

  final ThemeData theme;
  final String? user;
  final ThemeProvider themeProvider;

  @override
  Widget build(BuildContext context) {
    final countryCode = context.watch<LanguageProvider>().lang;
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Column(
          children: [
            Text(l10n.welcomeBack, style: theme.textTheme.titleSmall),
            SizedBox(height: 10),
            Text(user ?? "", style: theme.textTheme.bodyLarge),
          ],
        ),
        Spacer(),
        InkWell(
          onTap: () => toggleTheme(context),
          child: SvgPicture.asset(
            themeProvider.isDark ? Assets.darkModeIc : Assets.lightModeIc,
          ),
        ),
        SizedBox(width: 6.w),
        InkWell(
          onTap: () => switchLanguage(context),
          child: Container(
            width: 34.w,
            height: 32.h,
            decoration: BoxDecoration(
              color: themeProvider.isDark
                  ? AppColors.primaryDark
                  : AppColors.primaryLight,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: Text(
                 context.watch<LanguageProvider>().lang,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.onPrimaryLight,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

}
