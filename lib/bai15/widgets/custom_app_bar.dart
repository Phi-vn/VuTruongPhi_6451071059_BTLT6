import 'package:flutter/material.dart';

class CustomAppBar extends AppBar {
  CustomAppBar({
    super.key,
    required String title,
    List<Widget>? actions,
  }) : super(
          title: Text('$title - MSSV: 6451071059'),
          backgroundColor: Colors.blueAccent,
          actions: actions,
        );
}
