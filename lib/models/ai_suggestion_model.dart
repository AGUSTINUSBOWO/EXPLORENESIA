class AiActivity {
  final String time;        
  final String description; 
  final String details;     

  AiActivity({
    required this.time,
    required this.description,
    required this.details,
  });

  factory AiActivity.fromJson(Map<String, dynamic> json) {
    return AiActivity(
      time: json['time'] ?? '08:00',
      description: json['description'] ?? 'Tidak ada deskripsi',
      details: json['details'] ?? '',
    );
  }
}


class AiDailyPlan {
  final int day; 
  final List<AiActivity> activities; 

  AiDailyPlan({required this.day, required this.activities});


  factory AiDailyPlan.fromJson(Map<String, dynamic> json) {
    var activityList = json['activities'] as List;
    List<AiActivity> activities = activityList.map((i) => AiActivity.fromJson(i)).toList();

    return AiDailyPlan(
      day: json['day'] ?? 1,
      activities: activities,
    );
  }
}