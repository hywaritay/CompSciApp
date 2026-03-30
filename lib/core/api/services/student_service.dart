import '../api_client.dart';
import '../models/models.dart';

class StudentService {
  static Future<ApiResponse<List<StudentResponse>>> getAllStudents() async {
    return ApiClient.get<List<StudentResponse>>(
      '/Students',
      fromJsonT: (json) =>
          (json as List).map((e) => StudentResponse.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<PagedData<StudentResponse>>> getStudentsPaged({
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    return ApiClient.get<PagedData<StudentResponse>>(
      '/Students/paged',
      queryParams: {
        'pageNumber': pageNumber.toString(),
        'pageSize': pageSize.toString(),
      },
      fromJsonT: (json) =>
          PagedData.fromJson(json, (e) => StudentResponse.fromJson(e)),
    );
  }

  static Future<ApiResponse<StudentResponse>> getStudentById(String id) async {
    return ApiClient.get<StudentResponse>(
      '/Students/$id',
      fromJsonT: (json) => StudentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<StudentResponse>> createStudent(
    CreateStudentRequest request,
  ) async {
    return ApiClient.post<StudentResponse>(
      '/Students',
      body: request.toJson(),
      fromJsonT: (json) => StudentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<StudentResponse>> updateStudent(
    String id,
    CreateStudentRequest request,
  ) async {
    return ApiClient.put<StudentResponse>(
      '/Students/$id',
      body: request.toJson(),
      fromJsonT: (json) => StudentResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<bool>> deleteStudent(String id) async {
    return ApiClient.delete<bool>(
      '/Students/$id',
      fromJsonT: (json) => json as bool,
    );
  }
}
