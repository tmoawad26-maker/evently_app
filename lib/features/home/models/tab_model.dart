import 'package:flutter/material.dart';
import 'package:evently_app/l10n/app_localizations.dart';

class EventCategoryModel {
  final String id;
  final IconData iconPath;
  final String name;

  EventCategoryModel({
    required this.id,
    required this.iconPath,
    required this.name,
  });
  String localizedText(AppLocalizations l10n) => switch (id) {
    'sport' => l10n.categorySport,
    'birthday' => l10n.categoryBirthday,
    'meeting' => l10n.categoryMeeting,
    'book_club' => l10n.categoryBookClub,
    'exhibition' => l10n.categoryExhibition,
    _ => name,
  };
  static List<EventCategoryModel> tabBars = [
    EventCategoryModel(id: 'all', iconPath: Icons.grid_view_rounded, name: 'All'),
    EventCategoryModel(id: 'sport', iconPath: Icons.sports, name: 'Sport'),
    EventCategoryModel(id: 'birthday', iconPath: Icons.cake, name: 'BirthDay'),
    EventCategoryModel(id: 'meeting', iconPath: Icons.groups, name: 'Meeting'),
    EventCategoryModel(
      id: 'book_club',
      iconPath: Icons.menu_book,
      name: 'Book Club',
    ),
    EventCategoryModel(
      id: 'exhibition',
      iconPath: Icons.museum,
      name: 'Exhibition',
    ),
  ];
}
