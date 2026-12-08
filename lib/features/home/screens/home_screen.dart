import 'package:evently_app/core/providers/events_provider.dart';
import 'package:evently_app/features/home/models/tab_model.dart';
import 'package:evently_app/features/home/widgets/event_category_tab.dart';
import 'package:evently_app/features/home/widgets/event_list_view.dart';
import 'package:evently_app/features/home/widgets/home_header.dart';
import 'package:evently_app/features/providers/theme_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => context.read<EventsProvider>().streamEvents(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = FirebaseAuth.instance.currentUser?.email;
    final themeProvider = context.read<ThemeProvider>();
    final eventsProvider = context.watch<EventsProvider>();

    return SafeArea(
      child: DefaultTabController(
        length: EventCategoryModel.tabBars.length,
        initialIndex: 0,
        child: Scaffold(
          body: Padding(
            padding: EdgeInsets.all(24.r),
            child: Column(
              children: [
                HomeHeader(
                  theme: theme,
                  user: user,
                  themeProvider: themeProvider,
                ),
                SizedBox(height: 24.h),
                const EventCategoryTab(),
                SizedBox(height: 12.h),

                Expanded(
                  child: eventsProvider.isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: theme.colorScheme.primary,
                          ),
                        )
                      : eventsProvider.errorMessage != null
                      ? Center(child: Text(eventsProvider.errorMessage!))
                      : TabBarView(
                          children: EventCategoryModel.tabBars.map((category) {
                            final categoryEvents = category.id == 'all'
                                ? eventsProvider.events
                                : eventsProvider.events
                                      .where(
                                        (event) =>
                                            event.eventType == category.id,
                                      )
                                      .toList();

                            return EventListView(events: categoryEvents);
                          }).toList(),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
