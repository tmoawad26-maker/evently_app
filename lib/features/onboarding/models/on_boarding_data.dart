import 'package:evently_app/core/utils/assets.dart';

class OnBoardingData {
  const OnBoardingData({
    required this.lightImage,
    required this.darkImage,
    required this.titleKey,
    required this.descriptionKey,
  });

  final String lightImage;
  final String darkImage;
  final String titleKey;
  final String descriptionKey;

  String imageFor(bool isDark) => isDark ? darkImage : lightImage;

  static const pages = [
    OnBoardingData(
      lightImage: Assets.onBoardingLight1,
      darkImage: Assets.onBoardingDark1,
      titleKey: 'findEventsTitle',
      descriptionKey: 'findEventsDescription',
    ),
    OnBoardingData(
      lightImage: Assets.onBoardingLight3,
      darkImage: Assets.onBoardingPlanning,
      titleKey: 'eventPlanningTitle',
      descriptionKey: 'eventPlanningDescription',
    ),
    OnBoardingData(
      lightImage: Assets.onBoardingLight4,
      darkImage: Assets.onBoardingSharing,
      titleKey: 'shareMomentsTitle',
      descriptionKey: 'shareMomentsDescription',
    ),
  ];
}
