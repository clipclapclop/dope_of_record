import 'package:flutter/material.dart';

class GearScreen extends StatelessWidget {
  const GearScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gear')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Guns, scopes, loads, and loadouts will live here.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
