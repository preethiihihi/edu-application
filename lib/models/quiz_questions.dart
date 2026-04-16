class QuizQuestion {
  final int id;
  final String question;
  final List<String> options;
  final List<String> correctAnswers;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswers,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'],
      question: json['question'],
      options: List<String>.from(json['options'] ?? []),
      correctAnswers: List<String>.from(json['correctAnswers'] ?? []),
    );
  }
}
