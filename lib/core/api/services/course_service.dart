import '../api_client.dart';
import '../models/models.dart';

class CourseService {
  static Future<ApiResponse<List<CourseResponse>>> getAllCourses() async {
    return ApiClient.get<List<CourseResponse>>(
      '/Courses',
      fromJsonT: (json) =>
          (json as List).map((e) => CourseResponse.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<PagedData<CourseResponse>>> getCoursesPaged({
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    return ApiClient.get<PagedData<CourseResponse>>(
      '/Courses/paged',
      queryParams: {
        'pageNumber': pageNumber.toString(),
        'pageSize': pageSize.toString(),
      },
      fromJsonT: (json) =>
          PagedData.fromJson(json, (e) => CourseResponse.fromJson(e)),
    );
  }

  static Future<ApiResponse<CourseResponse>> getCourseById(String id) async {
    return ApiClient.get<CourseResponse>(
      '/Courses/$id',
      fromJsonT: (json) => CourseResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<CourseResponse>> createCourse(
    CreateCourseRequest request,
  ) async {
    return ApiClient.post<CourseResponse>(
      '/Courses',
      body: request.toJson(),
      fromJsonT: (json) => CourseResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<CourseResponse>> updateCourse(
    String id,
    CreateCourseRequest request,
  ) async {
    return ApiClient.put<CourseResponse>(
      '/Courses/$id',
      body: request.toJson(),
      fromJsonT: (json) => CourseResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<bool>> deleteCourse(String id) async {
    return ApiClient.delete<bool>(
      '/Courses/$id',
      fromJsonT: (json) => json as bool,
    );
  }
}
