import 'package:evently_app/features/home/widgets/tab_widget.dart';
import 'package:flutter/material.dart';

class ActiveCategoryTab extends StatelessWidget {
  const ActiveCategoryTab({
    super.key,
    required this.controller,
    required this.index,
    required this.text,
    required this.icon,
    required this.theme,
  });

  final TabController controller;
  final int index;
  final String text;
  final IconData icon;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) => TabWidget(
        text: text,
        icon: icon,
        isSelected: controller.index == index,
        theme: theme,
      ),
    );
  }
}
