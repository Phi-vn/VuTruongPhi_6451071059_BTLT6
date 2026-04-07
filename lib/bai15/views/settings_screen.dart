import 'package:flutter/material.dart';
import '../models/language_model.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/settings_tile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Use the Language model from models folder
  final List<Language> languages = [
    Language(name: 'English', code: 'en'),
    Language(name: 'Vietnamese', code: 'vi'),
  ];

  Language selectedLanguage = Language(name: 'Vietnamese', code: 'vi');

  // Show SimpleDialog for Language Selection
  Future<void> _showLanguageDialog() async {
    final Language? chosen = await showDialog<Language>(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Chọn ngôn ngữ'),
          children: languages.map((lang) {
            return SimpleDialogOption(
              onPressed: () => Navigator.pop(context, lang),
              child: Text(lang.name),
            );
          }).toList(),
        );
      },
    );

    if (chosen != null) {
      setState(() {
        selectedLanguage = chosen;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đã chọn: ${chosen.name}')),
      );
    }
  }

  // Show AlertDialog for Logout Confirmation
  Future<void> _showLogoutDialog() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Xác nhận'),
          content: const Text('Bạn có chắc muốn đăng xuất?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Không'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Có'),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      Navigator.pop(context); // Go back to login
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Settings',
      ),
      body: ListView(
        children: [
          SettingsTile(
            leading: Icons.language,
            title: 'Change Language',
            subtitle: 'Ngôn ngữ hiện tại: ${selectedLanguage.name}',
            onTap: _showLanguageDialog,
          ),
          const Divider(),
          SettingsTile(
            leading: Icons.logout,
            title: 'Logout',
            titleColor: Colors.red,
            onTap: _showLogoutDialog,
          ),
          const Divider(),
        ],
      ),
    );
  }
}
