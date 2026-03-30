import '../api_client.dart';
import '../models/models.dart';

class NoteService {
  static Future<ApiResponse<List<NoteResponse>>> getAllNotes() async {
    return ApiClient.get<List<NoteResponse>>(
      '/Notes',
      fromJsonT: (json) =>
          (json as List).map((e) => NoteResponse.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<PagedData<NoteResponse>>> getNotesPaged({
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    return ApiClient.get<PagedData<NoteResponse>>(
      '/Notes/paged',
      queryParams: {
        'pageNumber': pageNumber.toString(),
        'pageSize': pageSize.toString(),
      },
      fromJsonT: (json) =>
          PagedData.fromJson(json, (e) => NoteResponse.fromJson(e)),
    );
  }

  static Future<ApiResponse<NoteResponse>> getNoteById(String id) async {
    return ApiClient.get<NoteResponse>(
      '/Notes/$id',
      fromJsonT: (json) => NoteResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<NoteResponse>> uploadNote({
    required String courseName,
    required String courseCode,
    required String filePath,
  }) async {
    return ApiClient.uploadFile<NoteResponse>(
      '/Notes',
      filePath: filePath,
      fields: {'courseName': courseName, 'courseCode': courseCode},
      fromJsonT: (json) => NoteResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<NoteResponse>> updateNote(
    String id, {
    required String courseName,
    required String courseCode,
    String? filePath,
  }) async {
    return ApiClient.updateFile<NoteResponse>(
      '/Notes/$id',
      filePath: filePath,
      fields: {'courseName': courseName, 'courseCode': courseCode},
      fromJsonT: (json) => NoteResponse.fromJson(json),
    );
  }

  static Future<ApiResponse<bool>> deleteNote(String id) async {
    return ApiClient.delete<bool>(
      '/Notes/$id',
      fromJsonT: (json) => json as bool,
    );
  }

  static Future<List<int>> downloadNote(String id) async {
    return ApiClient.downloadFile('/Notes/$id/download');
  }
}
