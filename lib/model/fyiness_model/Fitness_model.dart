class FitnessActivity {
  String? id;
  String type; // e.g., Running, Gym, Walking
  int duration; // in minutes
  int calories;
  DateTime date;

  FitnessActivity({
    this.id,
    required this.type,
    required this.duration,
    required this.calories,
    required this.date,
  });

  // Convert to Map for Firebase
  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'duration': duration,
      'calories': calories,
      'date': date.toIso8601String(),
    };
  }

  // Create object from Firebase
  factory FitnessActivity.fromMap(Map<String, dynamic> map, String id) {
    return FitnessActivity(
      id: id,
      type: map['type'],
      duration: map['duration'],
      calories: map['calories'],
      date: DateTime.parse(map['date']),
    );
  }
}