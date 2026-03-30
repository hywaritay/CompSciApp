import '../api_client.dart';
import '../models/models.dart';

class PastQuestionService {
  static Future<ApiResponse<List<PastQuestionResponse>>>
  getAllPastQuestions() async {
    return ApiClient.get<List<PastQuestionResponse>>(
      '/PastQuestions',
      fromJsonT: (json) =>
          (json as List).map((e) => PastQuestionResponse.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<PagedData<PastQuestionResponse>>>
  getPastQuestionsPaged({int pageNumber = 1, int pageSize = 10}) async {
    return ApiClient.get<PagedData<PastQuestionResponse>>(
      '/PastQuestions/paged',
      queryParams: {
        'pageNumber': pageNumber.toString(),
        'pageSize': pageSize.toString(),
      },
      fromJsonT: (json) =>
          PagedData.fromJson(json, (e) => PastQuestionResponse.fromJson(e)),
    );
  }

  static Future<ApiResponse<PastQuestionResponse>> getPastQuestionById(
    String id,
  ) async {
    return ApiClient.get<PastQuestionResponse>(
      '/PastQuestions/$id',
      fromJsonT: (json) => PastQuestionResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<PastQuestionResponse>> uploadPastQuestion({
    required String courseName,
    required String courseCode,
    required String filePath,
  }) async {
    return ApiClient.uploadFile<PastQuestionResponse>(
      '/PastQuestions',
      filePath: filePath,
      fields: {'courseName': courseName, 'courseCode': courseCode},
      fromJsonT: (json) => PastQuestionResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<PastQuestionResponse>> updatePastQuestion(
    String id, {
    required String courseName,
    required String courseCode,
    String? filePath,
  }) async {
    return ApiClient.updateFile<PastQuestionResponse>(
      '/PastQuestions/$id',
      filePath: filePath,
      fields: {'courseName': courseName, 'courseCode': courseCode},
      fromJsonT: (json) => PastQuestionResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<bool>> deletePastQuestion(String id) async {
    return ApiClient.delete<bool>(
      '/PastQuestions/$id',
      fromJsonT: (json) => json as bool,
    );
  }

  static Future<List<int>> downloadPastQuestion(String id) async {
    return ApiClient.downloadFile('/PastQuestions/$id/download');
  }
}
