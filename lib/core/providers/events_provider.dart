import 'package:evently_app/core/services/firebase_utils.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EventsProvider extends ChangeNotifier {
  /// handle states
  List<Event> events = [];
  bool isLoading = false;
  String? errorMessage;
  List<Event> favouriteEvents = [];
  Future<void> addEvents(Event event) async {
    errorMessage = null;
    isLoading = true;
    notifyListeners();
    try {
      isLoading = false;
      await FirebaseUtils.addEvent(event);
      notifyListeners();
    } on FirebaseException catch (e) {
      isLoading = false;
      errorMessage = e.message;
      Exception(errorMessage);
      notifyListeners();
    }
  }

  /// get all  events
  Future<void> getEvents() async {
    errorMessage = null;
    isLoading = true;
    notifyListeners();
    try {
      events = await FirebaseUtils.getEvents();
    } catch (e) {
      errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Filter events by event type
  List<Event> eventsForCategory(String eventType) {
    if (eventType == 'All') return events;
    return events.where((event) => event.eventType == eventType).toList();
  }

  void toggleFavourites(Event event) {
    event.isFavourite = !event.isFavourite;
    FirebaseUtils.updateFavouriteEvents(event);
    notifyListeners();
  }

  Future<void> getFavouriteEvents() async {
    favouriteEvents = await FirebaseUtils.getFavouriteEvents();
    notifyListeners();
  }

  void streamEvents() {
    FirebaseUtils.streamEvents().listen((event) {
      events = event;
      notifyListeners();
    });
  }
}
