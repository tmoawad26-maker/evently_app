import 'package:flutter/material.dart';

class TabWidget extends StatelessWidget {
  const TabWidget({
    super.key,
    required this.theme,
    required this.text,
    required this.icon,
    required this.isSelected,
  });
  final String text;
  final IconData icon;
  final ThemeData theme;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: isSelected
              ? theme.colorScheme.onPrimary
              : theme.colorScheme.primary,
        ),
        SizedBox(width: 5),
        Text(text),
      ],
    );
  }
}
