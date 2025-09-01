import 'package:flutter/material.dart';

class EditEntryPage extends StatelessWidget {
  const EditEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Entry'),
      ),
      body: const Center(
        child: Text('Edit Entry Page'),
      ),
    );
  }
}