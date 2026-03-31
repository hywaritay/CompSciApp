import '../api_client.dart';
import '../models/models.dart';

class AssignmentService {
  static Future<ApiResponse<List<AssignmentResponse>>>
  getAllAssignments() async {
    return ApiClient.get<List<AssignmentResponse>>(
      '/Assignments',
      fromJsonT: (json) =>
          (json as List).map((e) => AssignmentResponse.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<PagedData<AssignmentResponse>>>
  getAssignmentsPaged({int pageNumber = 1, int pageSize = 10}) async {
    return ApiClient.get<PagedData<AssignmentResponse>>(
      '/Assignments/paged',
      queryParams: {
        'pageNumber': pageNumber.toString(),
        'pageSize': pageSize.toString(),
      },
      fromJsonT: (json) =>
          PagedData.fromJson(json, (e) => AssignmentResponse.fromJson(e)),
    );
  }

  static Future<ApiResponse<AssignmentResponse>> getAssignmentById(
    String id,
  ) async {
    return ApiClient.get<AssignmentResponse>(
      '/Assignments/$id',
      fromJsonT: (json) => AssignmentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<AssignmentResponse>> createAssignment({
    required String courseName,
    required String courseCode,
    required String assignmentTitle,
    required int importance,
    required DateTime dueDate,
    required String filePath,
  }) async {
    return ApiClient.uploadFile<AssignmentResponse>(
      '/Assignments',
      filePath: filePath,
      fields: {
        'courseName': courseName,
        'courseCode': courseCode,
        'assignmentTitle': assignmentTitle,
        'importance': importance.toString(),
        'dueDate': dueDate.toIso8601String(),
      },
      fromJsonT: (json) => AssignmentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<AssignmentResponse>> updateAssignment(
    String id, {
    required String courseName,
    required String courseCode,
    required String assignmentTitle,
    required int importance,
    required DateTime dueDate,
    String? filePath,
  }) async {
    return ApiClient.updateFile<AssignmentResponse>(
      '/Assignments/$id',
      filePath: filePath,
      fields: {
        'courseName': courseName,
        'courseCode': courseCode,
        'assignmentTitle': assignmentTitle,
        'importance': importance.toString(),
        'dueDate': dueDate.toIso8601String(),
      },
      fromJsonT: (json) => AssignmentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<bool>> deleteAssignment(String id) async {
    return ApiClient.delete<bool>(
      '/Assignments/$id',
      fromJsonT: (json) => json as bool,
    );
  }

  static Future<List<int>> downloadAssignment(String id) async {
    return ApiClient.downloadFile('/Assignments/$id/download');
  }
}
