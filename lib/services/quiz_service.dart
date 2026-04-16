import 'package:dio/dio.dart';
import '../models/quiz_questions.dart';

class QuizService {
  final Dio dio = Dio();

  Future<List<QuizQuestion>> getQuestions(int quizId) async {
    final response = await dio.get(
      "http://192.168.251.12:8080/quiz/$quizId/questions",
    );
    print("questions ${response}");
    return (response.data as List)
        .map((e) => QuizQuestion.fromJson(e))
        .toList();
  }
}
