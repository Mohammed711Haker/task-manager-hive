import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        children: const [
          ListTile(leading: Icon(Icons.color_lens), title: Text('تغيير الثيم')),
          ListTile(leading: Icon(Icons.language), title: Text('تغيير اللغة')),
          ListTile(leading: Icon(Icons.delete), title: Text('مسح جميع المهام')),
        ],
      ),
    );
  }
}
