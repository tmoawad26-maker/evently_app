import 'package:evently_app/l10n/app_localizations.dart';

class Event {
   Event({
     this.evId = '',
    required this.date,
    required this.eventType,
    required this.title,
    this.isFavourite = false,
    required this.imagePath, required this.description,
  });
   String evId;
  final String date;
  final String eventType;
  final String title;
   bool isFavourite;
  final String imagePath;
  final String description;
   factory Event.fromJson(Map<String, dynamic> json) {
     return Event(
         evId: json['id'] as String,
         date: json['date'] as String,
         eventType: json['eventType'] as String,
         title: json['title'] as String,
         isFavourite: json['isFavourite'] as bool? ?? false,
         imagePath: json['imagePath'] as String,
         description: json['description'] as String
     );
   }
  Map<String, Object?> toJson() => {
    'id': evId,
    'date': date,
    'eventType': eventType,
    'title': title,
    'isFavourite': isFavourite,
    'imagePath': imagePath,
    'description': description
  };
  String localizedTitle(AppLocalizations l10n) => switch (evId) {
    'birthday-1' => l10n.eventBirthdayTitle,
    'meeting-1' => l10n.eventMeetingTitle,
    'exhibition-1' => l10n.eventExhibitionTitle,
    'sport-1' => l10n.eventSportTitle,
    'book-club-1' => l10n.eventBookClubTitle,
    _ => title,
  };

  String localizedDate(AppLocalizations l10n) => switch (evId) {
    'birthday-1' => l10n.eventBirthdayDate,
    'meeting-1' => l10n.eventMeetingDate,
    'exhibition-1' => l10n.eventExhibitionDate,
    'sport-1' => l10n.eventSportDate,
    'book-club-1' => l10n.eventBookClubDate,
    _ => date,
  };
}
