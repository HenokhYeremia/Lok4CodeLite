class QuizResultModel {
  final String id;
  final String userId;
  final int totalQuestions;
  final int correctAnswers;
  final int score;
  final bool isPassed;
  final String createdAt;

  const QuizResultModel({
    required this.id,
    required this.userId,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.score,
    required this.isPassed,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'totalQuestions': totalQuestions,
    'correctAnswers': correctAnswers,
    'score': score,
    'isPassed': isPassed,
    'createdAt': createdAt,
  };

  factory QuizResultModel.fromJson(Map<String, dynamic> json) =>
      QuizResultModel(
        id: json['id'] as String,
        userId: json['userId'] as String,
        totalQuestions: json['totalQuestions'] as int,
        correctAnswers: json['correctAnswers'] as int,
        score: json['score'] as int,
        isPassed: json['isPassed'] as bool,
        createdAt: json['createdAt'] as String,
      );
}
