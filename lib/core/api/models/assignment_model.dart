class AssignmentResponse {
  final String id;
  final String courseName;
  final String courseCode;
  final String assignmentTitle;
  final int importance;
  final String importanceText;
  final String filePath;
  final String originalFileName;
  final DateTime dateCreated;
  final DateTime dueDate;

  AssignmentResponse({
    required this.id,
    required this.courseName,
    required this.courseCode,
    required this.assignmentTitle,
    required this.importance,
    required this.importanceText,
    required this.filePath,
    required this.originalFileName,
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
      filePath: json['filePath'] as String,
      originalFileName: json['originalFileName'] as String,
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
  final String? filePath;

  CreateAssignmentRequest({
    required this.courseName,
    required this.courseCode,
    required this.assignmentTitle,
    required this.importance,
    required this.dueDate,
    this.filePath,
  });

  Map<String, String> toFields() {
    return {
      'courseName': courseName,
      'courseCode': courseCode,
      'assignmentTitle': assignmentTitle,
      'importance': importance.toString(),
      'dueDate': dueDate.toIso8601String(),
    };
  }
}
