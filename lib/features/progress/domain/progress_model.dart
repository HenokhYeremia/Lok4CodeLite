class ProgressModel {
  final String userId;
  final List<int> completedLessonIds;
  final int totalLessons;
  final int lastQuizScore;
  final int bestQuizScore;
  final int quizAttemptCount;
  final double progressPercentage;
  final String updatedAt;

  const ProgressModel({
    required this.userId,
    this.completedLessonIds = const [],
    this.totalLessons = 0,
    this.lastQuizScore = 0,
    this.bestQuizScore = 0,
    this.quizAttemptCount = 0,
    this.progressPercentage = 0.0,
    required this.updatedAt,
  });

  String get statusLabel {
    if (progressPercentage >= 100) return 'Selesai';
    if (progressPercentage > 0) return 'Sedang Berjalan';
    return 'Mulai Belajar';
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'completedLessonIds': completedLessonIds,
    'totalLessons': totalLessons,
    'lastQuizScore': lastQuizScore,
    'bestQuizScore': bestQuizScore,
    'quizAttemptCount': quizAttemptCount,
    'progressPercentage': progressPercentage,
    'updatedAt': updatedAt,
  };

  factory ProgressModel.fromJson(Map<String, dynamic> json) => ProgressModel(
    userId: json['userId'] as String,
    completedLessonIds: List<int>.from(json['completedLessonIds'] as List),
    totalLessons: json['totalLessons'] as int,
    lastQuizScore: json['lastQuizScore'] as int,
    bestQuizScore: json['bestQuizScore'] as int,
    quizAttemptCount: json['quizAttemptCount'] as int,
    progressPercentage: (json['progressPercentage'] as num).toDouble(),
    updatedAt: json['updatedAt'] as String,
  );

  ProgressModel copyWith({
    String? userId,
    List<int>? completedLessonIds,
    int? totalLessons,
    int? lastQuizScore,
    int? bestQuizScore,
    int? quizAttemptCount,
    double? progressPercentage,
    String? updatedAt,
  }) => ProgressModel(
    userId: userId ?? this.userId,
    completedLessonIds: completedLessonIds ?? this.completedLessonIds,
    totalLessons: totalLessons ?? this.totalLessons,
    lastQuizScore: lastQuizScore ?? this.lastQuizScore,
    bestQuizScore: bestQuizScore ?? this.bestQuizScore,
    quizAttemptCount: quizAttemptCount ?? this.quizAttemptCount,
    progressPercentage: progressPercentage ?? this.progressPercentage,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
