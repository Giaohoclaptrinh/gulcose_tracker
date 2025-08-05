import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/glucose_record.dart';

class MeasurementCard extends StatelessWidget {
  final GlucoseRecord record;

  const MeasurementCard({super.key, required this.record});

  Color _getLevelColor() {
    if (record.value < 70) return Colors.orange;
    if (record.value > 200) return Colors.red;
    return Colors.green;
  }

  String _getLevelText() {
    if (record.value < 70) return 'Low';
    if (record.value > 200) return 'High';
    return 'Normal';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${record.value} mg/dL',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _getLevelColor(),
                  ),
                ),
                Chip(
                  label: Text(_getLevelText()),
                  backgroundColor: _getLevelColor().withOpacity(0.2),
                  labelStyle: TextStyle(
                    color: _getLevelColor(),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              DateFormat('MMM dd, yyyy - hh:mm a').format(record.dateTime),
              style: const TextStyle(color: Colors.grey),
            ),
            if (record.notes != null) ...[
              const SizedBox(height: 8),
              Text(
                record.notes!,
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
