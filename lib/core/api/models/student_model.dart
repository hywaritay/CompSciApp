class StudentResponse {
  final String id;
  final String firstName;
  final String lastName;
  final String fullName;
  final String studentId;
  final String programName;
  final int year;
  final int enrollmentYear;
  final int expectedGraduation;
  final DateTime createdAt;
  final DateTime? updatedAt;

  StudentResponse({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.fullName,
    required this.studentId,
    required this.programName,
    required this.year,
    required this.enrollmentYear,
    required this.expectedGraduation,
    required this.createdAt,
    this.updatedAt,
  });

  factory StudentResponse.fromJson(Map<String, dynamic> json) {
    return StudentResponse(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      fullName: json['fullName'] as String,
      studentId: json['studentId'] as String,
      programName: json['programName'] as String,
      year: json['year'] as int,
      enrollmentYear: json['enrollmentYear'] as int,
      expectedGraduation: json['expectedGraduation'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }
}

class CreateStudentRequest {
  final String firstName;
  final String lastName;
  final String studentId;
  final String programName;
  final int year;
  final int enrollmentYear;
  final int expectedGraduation;

  CreateStudentRequest({
    required this.firstName,
    required this.lastName,
    required this.studentId,
    required this.programName,
    required this.year,
    required this.enrollmentYear,
    required this.expectedGraduation,
  });

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'studentId': studentId,
      'programName': programName,
      'year': year,
      'enrollmentYear': enrollmentYear,
      'expectedGraduation': expectedGraduation,
    };
  }
}
