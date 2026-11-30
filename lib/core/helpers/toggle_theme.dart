import 'package:evently_app/features/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void toggleTheme(BuildContext context) {
    context.read<ThemeProvider>().toggleTheme();
  }