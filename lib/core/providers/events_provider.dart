import 'dart:async';
import 'dart:math';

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
  List<String> selectedImage = [];
  List<Event> filterEventList = [];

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

  /// get all events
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
    // List<Event> filterList = [];
    if (eventType == 'All') {
      return events;
    } else {
      events = filterEventList
          .where((event) => event.eventType == eventType)
          .toList();
      return events;
    }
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

  StreamSubscription<List<Event>> getFilterEvents(String eventName) {
    return FirebaseUtils.getFilterEvents(eventName).listen((event) {
      events = event;
      notifyListeners();
    });
  }
}
