import 'package:evently_app/features/home/manager/providers/layout_provider.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:evently_app/features/home/models/tab_model.dart';
import 'package:evently_app/features/home/widgets/event_card.dart';
import 'package:evently_app/features/home/widgets/event_category_tab.dart';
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
  final Set<String> _favoriteEventIds = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = FirebaseAuth.instance.currentUser?.email;
    final themeProvider = context.read<ThemeProvider>();

    return SafeArea(
      child: Consumer<LayoutProvider>(
        builder: (context, provider, child) {
          return DefaultTabController(
            length: EventCategoryModel.tabBars.length + 1,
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
                      child: TabBarView(
                        children: [
                          _buildEventList(null),
                          ...EventCategoryModel.tabBars.map(
                            (category) => _buildEventList(category.id),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEventList(String? category) {
    final events = EventModel.events
        .where((event) => category == null || event.category == category)
        .toList();

    return ListView.separated(
      padding: EdgeInsets.only(top: 4.h, bottom: 16.h),
      itemCount: events.length,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        final event = events[index];
        final isFavorite = _favoriteEventIds.contains(event.id);
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return EventCard(
          event: event,
          image: isDark ? event.darkImage : event.lightImage,
          isFavorite: isFavorite,
          onFavoriteTap: () {
            setState(() {
              if (isFavorite) {
                _favoriteEventIds.remove(event.id);
              } else {
                _favoriteEventIds.add(event.id);
              }
            });
          },
        );
      },
    );
  }
}

