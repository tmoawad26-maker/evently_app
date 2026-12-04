import 'package:evently_app/core/providers/events_provider.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:evently_app/features/home/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class EventListView extends StatelessWidget {
  const EventListView({
    super.key,
    required this.events,
  });
  final List<Event> events;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.only(top: 4.h, bottom: 16.h),
      itemCount: events.length,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) {
        final event = events[index];
        return EventCard(
          event: event, onFavouriteTap: () {
          context.read<EventsProvider>().toggleFavourites(event);
        },
        );
      },
    );
  }
}
