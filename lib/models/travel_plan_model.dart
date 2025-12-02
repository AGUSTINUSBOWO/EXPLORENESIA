

class TravelPlan {
  int? id;
  int userId;
  String title;
  String destination;
  String date;
  String? notes;
  String? startTime;
  

  final double? budgetAmount; 
  final String? budgetCurrency;
 

  TravelPlan({
    this.id,
    required this.userId,
    required this.title,
    required this.destination,
    required this.date,
    this.notes,
    this.startTime,
    this.budgetAmount,
    this.budgetCurrency,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'destination': destination,
      'date': date,
      'notes': notes,
      'startTime': startTime,
      'budgetAmount': budgetAmount,
      'budgetCurrency': budgetCurrency, 
    };
  }

  factory TravelPlan.fromMap(Map<String, dynamic> map) {
    return TravelPlan(
      id: map['id'],
      userId: map['userId'],
      title: map['title'],
      destination: map['destination'],
      date: map['date'],
      notes: map['notes'],
      startTime: map['startTime'],
      budgetAmount: map['budgetAmount'] != null ? (map['budgetAmount'] as num).toDouble() : null,
      budgetCurrency: map['budgetCurrency'],
    );
  }
}