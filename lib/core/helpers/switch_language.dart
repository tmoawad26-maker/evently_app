  import 'package:evently_app/features/providers/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void switchLanguage(BuildContext context) {
  context.read<LanguageProvider>().changeLanguage();
}
