class AssignmentResponse {
  final String id;
  final String courseName;
  final String courseCode;
  final String assignmentTitle;
  final int importance;
  final String importanceText;
  final DateTime dateCreated;
  final DateTime dueDate;

  AssignmentResponse({
    required this.id,
    required this.courseName,
    required this.courseCode,
    required this.assignmentTitle,
    required this.importance,
    required this.importanceText,
    required this.dateCreated,
    required this.dueDate,
  });

  factory AssignmentResponse.fromJson(Map<String, dynamic> json) {
    return AssignmentResponse(
      id: json['id'] as String,
      courseName: json['courseName'] as String,
      courseCode: json['courseCode'] as String,
      assignmentTitle: json['assignmentTitle'] as String,
      importance: json['importance'] as int,
      importanceText: json['importanceText'] as String,
      dateCreated: DateTime.parse(json['dateCreated'] as String),
      dueDate: DateTime.parse(json['dueDate'] as String),
    );
  }
}

class CreateAssignmentRequest {
  final String courseName;
  final String courseCode;
  final String assignmentTitle;
  final int importance;
  final DateTime dueDate;

  CreateAssignmentRequest({
    required this.courseName,
    required this.courseCode,
    required this.assignmentTitle,
    required this.importance,
    required this.dueDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'courseName': courseName,
      'courseCode': courseCode,
      'assignmentTitle': assignmentTitle,
      'importance': importance,
      'dueDate': dueDate.toIso8601String(),
    };
  }
}
