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

  static Future<ApiResponse<AssignmentResponse>> createAssignment(
    CreateAssignmentRequest request,
  ) async {
    return ApiClient.post<AssignmentResponse>(
      '/Assignments',
      body: request.toJson(),
      fromJsonT: (json) => AssignmentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<AssignmentResponse>> updateAssignment(
    String id,
    CreateAssignmentRequest request,
  ) async {
    return ApiClient.put<AssignmentResponse>(
      '/Assignments/$id',
      body: request.toJson(),
      fromJsonT: (json) => AssignmentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<bool>> deleteAssignment(String id) async {
    return ApiClient.delete<bool>(
      '/Assignments/$id',
      fromJsonT: (json) => json as bool,
    );
  }
}
