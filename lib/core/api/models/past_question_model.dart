class PastQuestionResponse {
  final String id;
  final String courseName;
  final String courseCode;
  final String filePath;
  final String originalFileName;
  final DateTime uploadDate;

  PastQuestionResponse({
    required this.id,
    required this.courseName,
    required this.courseCode,
    required this.filePath,
    required this.originalFileName,
    required this.uploadDate,
  });

  factory PastQuestionResponse.fromJson(Map<String, dynamic> json) {
    return PastQuestionResponse(
      id: json['id'] as String,
      courseName: json['courseName'] as String,
      courseCode: json['courseCode'] as String,
      filePath: json['filePath'] as String,
      originalFileName: json['originalFileName'] as String,
      uploadDate: DateTime.parse(json['uploadDate'] as String),
    );
  }
}
