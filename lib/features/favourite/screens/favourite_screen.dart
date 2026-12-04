import 'package:evently_app/core/providers/events_provider.dart';
import 'package:evently_app/features/home/widgets/event_list_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.all(16),
          child: EventListView(
            events: context.watch<EventsProvider>().favouriteEvents,
          ),
        ),
      ),
    );
  }
}
