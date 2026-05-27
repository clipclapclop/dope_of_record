import 'package:flutter/material.dart';

class DopeScreen extends StatelessWidget {
  const DopeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DOPE')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Pick a loadout to view its DOPE table.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
