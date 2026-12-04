import 'package:evently_app/features/home/models/tab_model.dart';
import 'package:evently_app/features/home/widgets/active_category_tab.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EventCategoryTab extends StatelessWidget {
  const EventCategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final tabController = DefaultTabController.of(context);

    return TabBar(
      indicator: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      labelColor: theme.colorScheme.onPrimary,
      labelStyle: theme.textTheme.titleMedium,
      isScrollable: true,
      tabAlignment: .start,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerHeight: 0,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      labelPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      unselectedLabelColor: theme.colorScheme.primary,
      tabs: [
        // ActiveCategoryTab(
        //   controller: tabController,
        //   index: 0,
        //   text: l10n.categoryAll,
        //   icon: Icons.grid_view_rounded,
        //   theme: theme,
        // ),
        ...EventCategoryModel.tabBars.asMap().entries.map((entry) {
          final category = entry.value;
          return ActiveCategoryTab(
            controller: tabController,
            index: entry.key,
            text: category.localizedText(l10n),
            icon: category.iconPath,
            theme: theme,
          );
        }),
      ],
    );
  }
}
