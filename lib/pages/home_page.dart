import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:glucose_tracker/models/glucose_record.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'charts_page.dart';
import 'history_page.dart';
import '../widgets/measurement_card.dart';

class GlucoseHomePage extends StatefulWidget {
  const GlucoseHomePage({super.key});

  @override
  State<GlucoseHomePage> createState() => _GlucoseHomePageState();
}

class _GlucoseHomePageState extends State<GlucoseHomePage> {
  List<GlucoseRecord> get latestRecords {
    return _records.length <= 7 ? _records : _records.sublist(0, 7);
  }

  final List<GlucoseRecord> _records = [];
  final TextEditingController _valueController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  User? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadRecords();
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      print('🟢 User loaded:');
      print('UID: ${user.uid}');
      print('Email: ${user.email}');
      print('Name: ${user.displayName}');
    } else {
      print('🔴 No current user found.');
    }

    setState(() {
      _currentUser = user;
    });
  }


  Future<void> _loadRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final recordsJson = prefs.getStringList('glucoseRecords') ?? [];
    setState(() {
      _records.addAll(
        recordsJson.map((json) => GlucoseRecord.fromJson(jsonDecode(json))).toList()
          ..sort((a, b) => b.dateTime.compareTo(a.dateTime)),
      );
    });
  }

  Future<void> _saveRecords() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'glucoseRecords',
      _records.map((r) => jsonEncode(r.toJson())).toList(),
    );
  }

  Future<void> _addRecord() async {
    if (_valueController.text.isEmpty) return;

    final record = GlucoseRecord(
      value: double.parse(_valueController.text),
      dateTime: DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      ),
      notes: _notesController.text.isNotEmpty ? _notesController.text : null,
    );

    setState(() {
      _records.insert(0, record);
      _records.sort((a, b) => b.dateTime.compareTo(a.dateTime));
    });

    _valueController.clear();
    _notesController.clear();
    await _saveRecords();
  }

  Future<void> _selectDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (pickedTime != null) {
      setState(() {
        _selectedTime = pickedTime;
      });
    }
  }

  void _logout() async {
    await FirebaseAuth.instance.signOut();
    if (context.mounted) {
      Navigator.of(context).pushReplacementNamed('/login'); // hoặc điều hướng đến trang đăng nhập
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Glucose Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChartsPage(records: _records),
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(


          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(_currentUser?.displayName ?? 'Người dùng'),

              accountEmail: Text(_currentUser?.email ?? 'Email chưa xác định'),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person, size: 40),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Hồ sơ người dùng'),
              onTap: () {
                Navigator.pop(context);
                // TODO: điều hướng tới trang hồ sơ nếu có
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Cài đặt'),
              onTap: () {
                Navigator.pop(context);
                // TODO: điều hướng tới trang cài đặt nếu có
              },
            ),
      ListTile(
        leading: const Icon(Icons.logout),
        title: const Text('Đăng xuất'),
        onTap: () async {
          try {
            await FirebaseAuth.instance.signOut();
            if (context.mounted) {
              Navigator.of(context).pushReplacementNamed('/login'); // Đưa về màn hình login
            }
          } catch (e) {
            print(' Lỗi khi đăng xuất: $e');
          }
        },
      ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _valueController,
              decoration: const InputDecoration(
                labelText: 'Mức đường huyết (mg/dL)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Ghi chú (ăn uống, thuốc, cảm xúc...)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.text,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () => _selectDate(context),
                    icon: const Icon(Icons.calendar_today),
                    label: Text(DateFormat('yyyy-MM-dd').format(_selectedDate)),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () => _selectTime(context),
                    icon: const Icon(Icons.access_time),
                    label: Text(_selectedTime.format(context)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _addRecord,
                child: const Text(
                    'Thêm ghi nhận',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),

                ),
              ),
            ),
            const Divider(height: 30),
            const Text(
              'Lịch sử ghi nhận',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ..._records.take(7).map((record) => MeasurementCard(record: record)).toList(),

                if (_records.length > 3)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white60,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),

                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HistoryPage(records: _records),
                            ),
                          );
                        },
                        child: const Text(
                          'Xem tất cả lịch sử',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),

              ],
            )


          ],
        ),
      ),
    );
  }
}
