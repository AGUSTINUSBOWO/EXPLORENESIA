// lib/models/activity_model.dart

class Activity {
  int? id;
  final int planId; 
  final int dayNumber;
  final String time; 
  final String description; 

  Activity({
    this.id,
    required this.planId,
    required this.dayNumber,
    required this.time,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'planId': planId,
      'dayNumber': dayNumber,
      'time': time,
      'description': description,
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'],
      planId: map['planId'],
      dayNumber: map['dayNumber'],
      time: map['time'],
      description: map['description'],
    );
  }
}