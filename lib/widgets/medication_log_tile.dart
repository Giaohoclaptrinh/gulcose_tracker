import 'package:flutter/material.dart';

class MedicationLogTile extends StatelessWidget {
  final String medicationName;
  final String time;
  final String? notes;
  final List<String> tags;

  const MedicationLogTile({
    super.key,
    required this.medicationName,
    required this.time,
    this.notes,
    required this.tags,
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
          const Icon(Icons.medication, size: 28, color: Colors.deepPurple),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(medicationName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Time: $time', style: TextStyle(color: Colors.grey[600])),
                if (tags.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    children: tags.map((tag) => Chip(label: Text(tag), backgroundColor: Colors.deepPurple[50])).toList(),
                  )
                ],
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
