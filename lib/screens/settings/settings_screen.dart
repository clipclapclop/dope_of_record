import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.straighten),
            title: Text('Units'),
            subtitle: Text('Imperial / Metric, MIL / MOA default'),
          ),
          ListTile(
            leading: Icon(Icons.color_lens_outlined),
            title: Text('Theme'),
            subtitle: Text('System / Light / Dark'),
          ),
          ListTile(
            leading: Icon(Icons.backup_outlined),
            title: Text('Backup & Restore'),
            subtitle: Text('Configure backup location and trigger'),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('About'),
          ),
        ],
      ),
    );
  }
}
