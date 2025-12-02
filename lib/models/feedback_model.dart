

class FeedbackModel {
  final int? id;
  final int userId;
  final String suggestion;
  final String impression;

  FeedbackModel({
    this.id,
    required this.userId,
    required this.suggestion,
    required this.impression,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'suggestion': suggestion,
      'impression': impression,
    };
  }
}