import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6EC6FF), // Light blue background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.account_circle, size: 28),
        title: const Text('History'),
        centerTitle: true,
        actions: const [Icon(Icons.notifications_none)],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          _buildFilterBar(),
          const SizedBox(height: 10),
          _buildStatsSection(),
          const SizedBox(height: 10),
          _buildAddLogButton(),
          const Expanded(
            child: _GlucoseLogList(), // danh sách bản ghi
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show bottom sheet / dialog to add new glucose log
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _FilterChip(label: '3D', selected: true),
          _FilterChip(label: '7D'),
          _FilterChip(label: '14D'),
          _FilterChip(label: '30D'),
          _FilterChip(label: '90D'),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _StatItem(label: 'Avg', value: '120'),
          _StatItem(label: 'Prior Avg', value: '100'),
          _StatItem(label: 'Low', value: '85'),
          _StatItem(label: 'High', value: '200'),
          _A1CStatus(),
        ],
      ),
    );
  }

  Widget _buildAddLogButton() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 4,
        ),
        onPressed: () {
          // mở bottom sheet chọn loại log (Glucose)
        },
        child: const Text('ADD LOGS'),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;

  const _FilterChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: selected ? Colors.white : Colors.transparent,
      shape: StadiumBorder(side: BorderSide(color: Colors.white)),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

class _A1CStatus extends StatelessWidget {
  const _A1CStatus();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text('⚠️ A1C 5.8%', style: TextStyle(color: Colors.white, fontSize: 12)),
    );
  }
}

class _GlucoseLogList extends StatelessWidget {
  const _GlucoseLogList();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: const [
        SizedBox(height: 16),
        Text('Yesterday', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        _GlucoseLogTile(value: '200', time: '11:48'),
        _GlucoseLogTile(value: '188', time: '10:18', note: 'Good sleep', tags: ['Before Dinner', 'Abnormal', 'After Exercise']),
      ],
    );
  }
}

class _GlucoseLogTile extends StatelessWidget {
  final String value;
  final String time;
  final String? note;
  final List<String>? tags;

  const _GlucoseLogTile({required this.value, required this.time, this.note, this.tags});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.opacity, color: Colors.blue),
        title: Text('$value mg/dL'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (note != null) Text(note!, style: const TextStyle(fontSize: 12)),
            if (tags != null)
              Wrap(
                spacing: 4,
                children: tags!.map((tag) => Chip(label: Text(tag), backgroundColor: Colors.grey.shade200)).toList(),
              ),
          ],
        ),
        trailing: Text(time),
      ),
    );
  }
}