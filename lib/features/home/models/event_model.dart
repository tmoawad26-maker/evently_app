import 'package:evently_app/core/utils/assets.dart';
import 'package:evently_app/l10n/app_localizations.dart';

class EventModel {
  const EventModel({
    required this.id,
    required this.date,
    required this.category,
    required this.title,
    required this.lightImage,
    required this.darkImage,
  });

  final String id;
  final String date;
  final String category;
  final String title;
  final String lightImage;
  final String darkImage;
  String localizedTitle(AppLocalizations l10n) => switch (id) {
    'birthday-1' => l10n.eventBirthdayTitle,
    'meeting-1' => l10n.eventMeetingTitle,
    'exhibition-1' => l10n.eventExhibitionTitle,
    'sport-1' => l10n.eventSportTitle,
    'book-club-1' => l10n.eventBookClubTitle,
    _ => title,
  };

  String localizedDate(AppLocalizations l10n) => switch (id) {
    'birthday-1' => l10n.eventBirthdayDate,
    'meeting-1' => l10n.eventMeetingDate,
    'exhibition-1' => l10n.eventExhibitionDate,
    'sport-1' => l10n.eventSportDate,
    'book-club-1' => l10n.eventBookClubDate,
    _ => date,
  };

  static const List<EventModel> events = [
    EventModel(
      id: 'birthday-1',
      date: '21 Jan',
      category: 'birthday',
      title: 'This is a Birthday Party',
      lightImage: Assets.imagesBirthdayLight,
      darkImage: Assets.imagesBirthdayDark,
    ),
    EventModel(
      id: 'meeting-1',
      date: '22 Jan',
      category: 'meeting',
      title: 'Meeting for Updating The Development Method',
      lightImage: Assets.imagesMeetingLight,
      darkImage: Assets.imagesMeetingDark,
    ),
    EventModel(
      id: 'exhibition-1',
      date: '23 Jan',
      category: 'exhibition',
      title: 'Art and Design Exhibition',
      lightImage: Assets.imagesExhibitionLight,
      darkImage: Assets.imagesExhibitionDark,
    ),
    EventModel(
      id: 'sport-1',
      date: '24 Jan',
      category: 'sport',
      title: 'Community Sports Day',
      lightImage: Assets.imagesSportLight,
      darkImage: Assets.imagesSportDark,
    ),
    EventModel(
      id: 'book-club-1',
      date: '25 Jan',
      category: 'book_club',
      title: 'Monthly Book Club',
      lightImage: Assets.imagesBookClubLight,
      darkImage: Assets.imagesBooClubDark,
    ),
  ];
}
