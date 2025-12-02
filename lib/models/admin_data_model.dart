
class PlanWithUser {
  final String planTitle;
  final String planDestination;
  final String planDate;
  final String username;

  PlanWithUser({
    required this.planTitle,
    required this.planDestination,
    required this.planDate,
    required this.username,
  });
}


class FeedbackWithUser {
  final String suggestion;
  final String impression;
  final String username;

  FeedbackWithUser({
    required this.suggestion,
    required this.impression,
    required this.username,
  });
}