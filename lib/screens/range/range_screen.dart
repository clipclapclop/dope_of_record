import 'package:flutter/material.dart';

class RangeScreen extends StatelessWidget {
  const RangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Range')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Start a range session to log shots.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
