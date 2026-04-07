import 'package:flutter/material.dart';

class AppUtils {
  static void logNavigation(String pageName) {
    debugPrint('Navigating to: $pageName');
  }

  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
