import 'package:flutter/material.dart';

class WeightLogTile extends StatelessWidget {
  final String weight;
  final String time;
  final String? notes;

  const WeightLogTile({
    super.key,
    required this.weight,
    required this.time,
    this.notes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            offset: Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.monitor_weight, size: 28, color: Colors.blue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weight: $weight', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Time: $time', style: TextStyle(color: Colors.grey[600])),
                if (notes != null) ...[
                  const SizedBox(height: 4),
                  Text(notes!, style: const TextStyle(fontStyle: FontStyle.italic)),
                ]
              ],
            ),
          )
        ],
      ),
    );
  }
}