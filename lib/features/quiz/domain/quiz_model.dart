class QuizModel {
  final int id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;

  const QuizModel({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'question': question,
    'options': options,
    'correctAnswerIndex': correctAnswerIndex,
    'explanation': explanation,
  };

  factory QuizModel.fromJson(Map<String, dynamic> json) => QuizModel(
    id: json['id'] as int,
    question: json['question'] as String,
    options: List<String>.from(json['options'] as List),
    correctAnswerIndex: json['correctAnswerIndex'] as int,
    explanation: json['explanation'] as String,
  );
}
