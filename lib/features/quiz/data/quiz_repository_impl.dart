import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/local_storage_service.dart';
import '../domain/quiz_model.dart';
import '../domain/quiz_repository.dart';
import '../domain/quiz_result_model.dart';

class QuizRepositoryImpl implements QuizRepository {
  final ApiClient _apiClient;
  final LocalStorageService _storage;

  QuizRepositoryImpl(this._apiClient, this._storage);

  @override
  Future<List<QuizModel>> getQuizQuestions() async {
    return _staticQuestions;
  }

  @override
  Future<QuizResultModel> submitQuizResult(QuizResultModel result) async {
    try {
      await _apiClient.post(
        '/posts',
        data: {
          'userId': result.userId,
          'score': result.score,
          'correctAnswers': result.correctAnswers,
          'totalQuestions': result.totalQuestions,
          'isPassed': result.isPassed,
          'createdAt': result.createdAt,
        },
      );
    } catch (_) {
      // Tetap simpan lokal walau POST gagal
    }
    return result;
  }

  @override
  Future<void> saveQuizResultLocal(QuizResultModel result) async {
    final history = _getHistory();
    history.add(result.toJson());
    await _storage.put(AppConstants.quizScoresKey, history);
  }

  @override
  Future<List<QuizResultModel>> getQuizHistory() async {
    return _getHistory().map(QuizResultModel.fromJson).toList();
  }

  List<Map<String, dynamic>> _getHistory() {
    final raw = _storage.get<dynamic>(AppConstants.quizScoresKey);
    if (raw is! List) return [];
    return raw
        .whereType<Map>()
        .map(
          (entry) => entry.map((key, value) => MapEntry(key.toString(), value)),
        )
        .toList();
  }

  static const List<QuizModel> _staticQuestions = [
    QuizModel(
      id: 1,
      question: 'Apa fungsi dari keyword "var" di Dart?',
      options: [
        'Untuk mendeklarasikan variabel',
        'Untuk membuat fungsi',
        'Untuk mengimport library',
        'Untuk menampilkan output',
      ],
      correctAnswerIndex: 0,
      explanation:
          '"var" digunakan untuk mendeklarasikan variabel tanpa perlu menyebutkan tipe data secara eksplisit.',
    ),
    QuizModel(
      id: 2,
      question:
          'Tipe data apa yang digunakan untuk menyimpan nilai benar/salah di Dart?',
      options: ['int', 'String', 'bool', 'double'],
      correctAnswerIndex: 2,
      explanation:
          'Tipe data "bool" digunakan untuk menyimpan nilai boolean yaitu true atau false.',
    ),
    QuizModel(
      id: 3,
      question: 'Apa output dari kode: print(5 + 3 * 2)?',
      options: ['16', '11', '13', '10'],
      correctAnswerIndex: 1,
      explanation:
          'Operator perkalian (*) dieksekusi terlebih dahulu sebelum penjumlahan (+), jadi 5 + (3 * 2) = 11.',
    ),
    QuizModel(
      id: 4,
      question:
          'Perintah mana yang digunakan untuk mengulang kode dengan jumlah perulangan yang sudah diketahui?',
      options: ['while', 'for', 'if', 'switch'],
      correctAnswerIndex: 1,
      explanation:
          '"for loop" digunakan ketika jumlah perulangan sudah diketahui, misalnya for (int i = 0; i < 5; i++).',
    ),
    QuizModel(
      id: 5,
      question:
          'Apa tipe data yang tepat untuk menyimpan daftar nilai mahasiswa?',
      options: ['int', 'Map', 'List', 'Set'],
      correctAnswerIndex: 2,
      explanation:
          '"List" digunakan untuk menyimpan kumpulan data yang berurutan (seperti array), cocok untuk daftar nilai.',
    ),
    QuizModel(
      id: 6,
      question:
          'Bagaimana cara mendefinisikan fungsi di Dart yang menerima dua parameter dan mengembalikan nilai?',
      options: [
        'void fungsiku(a, b)',
        'int fungsiku(int a, int b) { return a + b; }',
        'function fungsiku(a, b) => a + b',
        'def fungsiku(a, b): return a + b',
      ],
      correctAnswerIndex: 1,
      explanation:
          'Di Dart, fungsi didefinisikan dengan tipe data return, nama fungsi, parameter, dan body fungsi.',
    ),
    QuizModel(
      id: 7,
      question:
          'Apa yang dilakukan operator "==" pada dua objek String di Dart?',
      options: [
        'Membandingkan referensi memori',
        'Membandingkan nilai string',
        'Menggabungkan dua string',
        'Menyalin string',
      ],
      correctAnswerIndex: 1,
      explanation:
          'Operator "==" di Dart membandingkan nilai (content equality) dari dua string, bukan referensinya.',
    ),
    QuizModel(
      id: 8,
      question: 'Apa kegunaan kata kunci "final" di Dart?',
      options: [
        'Variabel hanya bisa diisi sekali',
        'Variabel bisa diubah kapan saja',
        'Variabel bersifat global',
        'Variabel otomatis terhapus',
      ],
      correctAnswerIndex: 0,
      explanation:
          '"final" digunakan untuk mendeklarasikan variabel yang hanya bisa diinisialisasi satu kali dan tidak bisa diubah.',
    ),
  ];
}
