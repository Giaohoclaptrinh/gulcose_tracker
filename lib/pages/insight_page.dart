import 'package:flutter/material.dart';

class InsightPage extends StatelessWidget {
  const InsightPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insight'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Insight Content Here'),
      ),
    );
  }
}