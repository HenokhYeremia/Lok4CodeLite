import 'quiz_model.dart';
import 'quiz_result_model.dart';

abstract class QuizRepository {
  Future<List<QuizModel>> getQuizQuestions();
  Future<QuizResultModel> submitQuizResult(QuizResultModel result);
  Future<void> saveQuizResultLocal(QuizResultModel result);
  Future<List<QuizResultModel>> getQuizHistory();
}
