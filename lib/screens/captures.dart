import 'package:flutter/material.dart';

class CapturesScreen extends StatelessWidget {
  const CapturesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Captures'),
      ),
      body: const Center(
        child: Text('Captures screen'),
      ),
    );
  }
}
