import 'package:evently_app/core/widgets/custom_back_button.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 68,      
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: CustomBackButton(
          onPressed: () => Navigator.pop(context),
        ),
      ),
      title: Text(
        AppLocalizations.of(context)!.addEventTitle,
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
