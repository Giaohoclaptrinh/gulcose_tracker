class GlucoseRecord {
  final double value;
  final DateTime dateTime;
  final String? notes;

  GlucoseRecord({
    required this.value,
    required this.dateTime,
    this.notes,
  });

  factory GlucoseRecord.fromJson(Map<String, dynamic> json) {
    return GlucoseRecord(
      value: json['value'],
      dateTime: DateTime.parse(json['dateTime']),
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'value': value,
      'dateTime': dateTime.toIso8601String(),
      'notes': notes,
    };
  }
}
