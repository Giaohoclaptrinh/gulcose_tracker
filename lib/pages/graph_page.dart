import 'package:flutter/material.dart';

class GraphPage extends StatelessWidget {
  const GraphPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Graph'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Graph Content Here'),
      ),
    );
  }
}
