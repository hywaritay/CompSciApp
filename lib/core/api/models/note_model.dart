class NoteResponse {
  final String id;
  final String courseName;
  final String courseCode;
  final String filePath;
  final String originalFileName;
  final DateTime uploadDate;

  NoteResponse({
    required this.id,
    required this.courseName,
    required this.courseCode,
    required this.filePath,
    required this.originalFileName,
    required this.uploadDate,
  });

  factory NoteResponse.fromJson(Map<String, dynamic> json) {
    return NoteResponse(
      id: json['id'] as String,
      courseName: json['courseName'] as String,
      courseCode: json['courseCode'] as String,
      filePath: json['filePath'] as String,
      originalFileName: json['originalFileName'] as String,
      uploadDate: DateTime.parse(json['uploadDate'] as String),
    );
  }
}
