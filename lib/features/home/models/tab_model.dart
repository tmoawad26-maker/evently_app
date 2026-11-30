import 'package:flutter/material.dart';
import 'package:evently_app/l10n/app_localizations.dart';

class EventCategoryModel {
  final String id;
  final IconData iconPath;
  final String text;

  EventCategoryModel({
    required this.id,
    required this.iconPath,
    required this.text,
  });
  String localizedText(AppLocalizations l10n) => switch (id) {
    'sport' => l10n.categorySport,
    'birthday' => l10n.categoryBirthday,
    'meeting' => l10n.categoryMeeting,
    'book_club' => l10n.categoryBookClub,
    'exhibition' => l10n.categoryExhibition,
    _ => text,
  };
  static List<EventCategoryModel> tabBars = [
    EventCategoryModel(id: 'sport', iconPath: Icons.sports, text: 'Sport'),
    EventCategoryModel(id: 'birthday', iconPath: Icons.cake, text: 'BirthDay'),
    EventCategoryModel(id: 'meeting', iconPath: Icons.groups, text: 'Meeting'),
    EventCategoryModel(
      id: 'book_club',
      iconPath: Icons.menu_book,
      text: 'Book Club',
    ),
    EventCategoryModel(
      id: 'exhibition',
      iconPath: Icons.museum,
      text: 'Exhibition',
    ),
  ];
}
