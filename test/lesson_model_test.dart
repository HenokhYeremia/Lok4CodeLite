import 'package:flutter_test/flutter_test.dart';
import 'package:lok4code_mobile_lite/features/lessons/domain/lesson_model.dart';

void main() {
  test('JSONPlaceholder data is presented as Indonesian course content', () {
    final lesson = LessonModel.fromJsonPlaceholder({
      'id': 1,
      'title': 'sunt aut facere repellat provident',
      'body': 'quia et suscipit',
    });

    expect(lesson.title, 'Variabel dan Nilai');
    expect(lesson.description, contains('variabel'));
    expect(lesson.content, contains('Variabel adalah'));
    expect(lesson.title, isNot(contains('sunt aut')));
  });
}
