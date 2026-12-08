import 'package:flutter/material.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/assets.dart';

class EventCategoryModel {
  final String id;
  final IconData iconPath;
  final String name;
  final String? lightImagePath;
  final String? darkImagePath;

  EventCategoryModel({
    required this.id,
    required this.iconPath,
    required this.name,
    this.lightImagePath,
    this.darkImagePath,
  });
  String localizedText(AppLocalizations l10n) => switch (id) {
    'sport' => l10n.categorySport,
    'birthday' => l10n.categoryBirthday,
    'meeting' => l10n.categoryMeeting,
    'book_club' => l10n.categoryBookClub,
    'exhibition' => l10n.categoryExhibition,
    _ => name,
  };
  static final List<EventCategoryModel> categories = [
    EventCategoryModel(
      id: 'sport',
      iconPath: Icons.sports,
      name: 'Sport',
      lightImagePath: Assets.imagesSportLight,
      darkImagePath: Assets.imagesSportDark,
    ),
    EventCategoryModel(
      id: 'birthday',
      iconPath: Icons.cake,
      name: 'BirthDay',
      lightImagePath: Assets.imagesBirthdayLight,
      darkImagePath: Assets.imagesBirthdayDark,
    ),
    EventCategoryModel(
      id: 'meeting',
      iconPath: Icons.groups,
      name: 'Meeting',
      lightImagePath: Assets.imagesMeetingLight,
      darkImagePath: Assets.imagesMeetingDark,
    ),
    EventCategoryModel(
      id: 'book_club',
      iconPath: Icons.menu_book,
      name: 'Book Club',
      lightImagePath: Assets.imagesBookClubLight,
      darkImagePath: Assets.imagesBooClubDark,
    ),
    EventCategoryModel(
      id: 'exhibition',
      iconPath: Icons.museum,
      name: 'Exhibition',
      lightImagePath: Assets.imagesExhibitionLight,
      darkImagePath: Assets.imagesExhibitionDark,
    ),
  ];

  static List<String> get eventTypes =>
      categories.map((category) => category.id).toList(growable: false);

  static List<String> get eventImages => categories
      .map((category) => category.lightImagePath!)
      .toList(growable: false);

  static final List<EventCategoryModel> tabBars = [
    EventCategoryModel(
      id: 'all',
      iconPath: Icons.grid_view_rounded,
      name: 'All',
    ),
    ...categories,
  ];
}
