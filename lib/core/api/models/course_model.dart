class CourseResponse {
  final String id;
  final String courseCode;
  final String courseName;
  final int creditHour;
  final String staff;
  final DateTime createdAt;
  final DateTime? updatedAt;

  CourseResponse({
    required this.id,
    required this.courseCode,
    required this.courseName,
    required this.creditHour,
    required this.staff,
    required this.createdAt,
    this.updatedAt,
  });

  factory CourseResponse.fromJson(Map<String, dynamic> json) {
    return CourseResponse(
      id: json['id'] as String,
      courseCode: json['courseCode'] as String,
      courseName: json['courseName'] as String,
      creditHour: json['creditHour'] as int,
      staff: json['staff'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }
}

class CreateCourseRequest {
  final String courseCode;
  final String courseName;
  final int creditHour;
  final String staff;

  CreateCourseRequest({
    required this.courseCode,
    required this.courseName,
    required this.creditHour,
    required this.staff,
  });

  Map<String, dynamic> toJson() {
    return {
      'courseCode': courseCode,
      'courseName': courseName,
      'creditHour': creditHour,
      'staff': staff,
    };
  }
}
