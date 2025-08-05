import 'package:flutter/material.dart';
import 'package:glucose_tracker/models/glucose_record.dart';
import 'package:glucose_tracker/widgets/measurement_card.dart';

class HistoryPage extends StatelessWidget {
  final List<GlucoseRecord> records;

  const HistoryPage({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header: Back + Title + Filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Row(
                children: [
                  // Nút back
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),

                  const SizedBox(width: 8),

                  // Tiêu đề "Lịch sử"
                  const Expanded(
                    child: Text(
                      'Lịch sử',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  // Nút lọc
                  IconButton(
                    icon: const Icon(Icons.filter_list),
                    onPressed: () {
                      // Chưa triển khai filter
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Tính năng lọc chưa sẵn sàng.')),
                      );
                    },
                  ),
                ],
              ),
            ),

            const Divider(),

            // Danh sách các bản ghi
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: records.length,
                itemBuilder: (context, index) {
                  return MeasurementCard(record: records[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
