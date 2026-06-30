import '../../../core/network/api_client.dart';
import '../domain/lesson_model.dart';

class LessonApiService {
  final ApiClient _client;

  LessonApiService(this._client);

  static const String _endpoint = '/posts';

  Future<List<LessonModel>> fetchLessons() async {
    final response = await _client.get(_endpoint);
    final List<dynamic> data = response.data as List<dynamic>;
    return data
        .take(10)
        .map((e) => LessonModel.fromJsonPlaceholder(e as Map<String, dynamic>))
        .toList();
  }
}
