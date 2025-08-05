import 'package:flutter/material.dart';
import '../widgets/header_clipper.dart';
import '../widgets/stat_column.dart';
import '../widgets/glucose_log_tile.dart';
import '../widgets/medication_log_tile.dart';
import '../widgets/weight_log_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTimeFrame = 0;
  final List<String> timeFrames = ['3D', '7D', '14D', '30D', '90D'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            children: [
              _buildHeader(),
              Expanded(child: _buildLogList()),
            ],
          ),
          // Nút ADD LOGS nằm giữa header
          Positioned(
            top: MediaQuery.of(context).padding.top + 280,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shadowColor: Colors.black26,
                  elevation: 15,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                ),
                child: const Text(
                  'ADD LOGS',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      // 👇 Thêm thanh chuyển trang dưới cùng (Bottom Navigation)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // hoặc trang hiện tại
        onTap: (index) {
          // TODO: Thêm logic chuyển tab tại đây nếu cần
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.insights),
            label: 'Insight',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Graph',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medication),
            label: 'Medication',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }




  Widget _buildHeader() {
    return ClipPath(
      clipper: HeaderClipper(),
      child: Container(
        color: const Color(0xFF5A9BF6),
        padding: const EdgeInsets.only(top: 10, bottom: 40, left: 20, right: 20),
        child: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  const Text('History', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(Icons.notifications_none, color: Colors.white, size: 26),
                    onPressed: () {},
                  )
                ],
              ),
              const SizedBox(height: 10),
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(timeFrames.length, (index) {
                    bool selected = index == selectedTimeFrame;
                    return GestureDetector(
                      onTap: () => setState(() => selectedTimeFrame = index),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: selected ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: selected
                              ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              offset: const Offset(0, 3),
                              blurRadius: 6,
                            )
                          ]
                              : null,
                        ),
                        child: Text(
                          timeFrames[index],
                          style: TextStyle(
                            color: selected ? const Color(0xFF5A9BF6) : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  StatColumn(label: 'Avg', value: '120'),
                  StatColumn(label: 'Prior Avg', value: '100'),
                  StatColumn(label: 'Low', value: '85'),
                  StatColumn(label: 'High', value: '200'),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.info_outline, size: 16, color: Colors.black45),
                    SizedBox(width: 6),
                    Text('A1C N/A', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Tags', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16)),
                  Text('All Logs', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddLogButton() {
    return Center(
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shadowColor: Colors.black26,
          elevation: 15,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: const Text(
          'ADD LOGS',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildLogList() {
    return Expanded(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: const [
            SizedBox(height: 40), // ← thêm khoảng cách này
            Center(
              child: Text('Yesterday',
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 10),
            GlucoseLogTile(
                icon: Icons.water_drop,
                value: '200 mg/dL',
                time: '11:48',
                tags: [],
                notes: null),
            GlucoseLogTile(
                icon: Icons.water_drop,
                value: '188 mg/dL',
                time: '10:18',
                tags: ['Before Dinner', 'Abnormal', 'After Exercise'],
                notes: 'Good sleep'),
            MedicationLogTile(
                medicationName: 'Canagliflozin',
                time: '09:53',
                notes: 'Medication working well',
                tags: ['Normal', 'Before Dinner']),
            WeightLogTile(weight: '149 lbs', time: '08:30', notes: 'Slightly lower'),
            SizedBox(height: 70),
          ],
        ),
      ),
    );
  }

}
