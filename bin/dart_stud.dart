void main() {
  
  final Map<String, Map<String, int>> journal = {
    'Иванов Иван': {'Математика': 5, 'Физика': 4, 'Информатика': 5, 'История': 4},
    'Петров Петр': {'Математика': 3, 'Физика': 3, 'Информатика': 4, 'История': 5},
    'Сидоров Сидор': {'Математика': 5, 'Физика': 5, 'Информатика': 5, 'История': 5},
    'Кузнецов Алексей': {'Математика': 4, 'Физика': 4, 'Информатика': 4, 'История': 4},
    'Смирнова Анна': {'Математика': 2, 'Физика': 3, 'Информатика': 3, 'История': 4},
    'Волков Дмитрий': {'Математика': 5, 'Физика': 2, 'Информатика': 5, 'История': 3},
  };

  print('АНАЛИТИКА УСПЕВАЕМОСТИ\n');

  // 1. Категории студентов по среднему баллу
  print('1. Категории студентов:');
  List<String> excellent = [], good = [], others = [];
  journal.forEach((student, subjects) {
    double avg = subjects.values.reduce((a, b) => a + b) / subjects.length;
    if (avg >= 4.5) excellent.add(student);
    else if (avg >= 3.5) good.add(student);
    else others.add(student);
  });
  print('   Отличники (≥4.5): ${excellent.isEmpty ? "нет" : excellent.join(", ")}');
  print('   Хорошисты (3.5-4.5): ${good.isEmpty ? "нет" : good.join(", ")}');
  print('   Остальные: ${others.isEmpty ? "нет" : others.join(", ")}\n');

  // 2. Количество каждой оценки 
  print('2. Количество оценок:');
  Map<int, int> gradeCount = {2: 0, 3: 0, 4: 0, 5: 0};
  journal.forEach((_, subjects) {
    subjects.forEach((_, grade) {
      if (gradeCount.containsKey(grade)) gradeCount[grade] = gradeCount[grade]! + 1;
    });
  });
  gradeCount.forEach((grade, count) => print('   Оценка $grade: $count раз'));
  print('');

  // 3. Студенты с 5 по каждому предмету
  print('3. Студенты с 5 по предметам:');
  Set<String> allSubjects = {};
  journal.forEach((_, subjects) => allSubjects.addAll(subjects.keys));
  allSubjects.forEach((subject) {
    List<String> students = [];
    journal.forEach((student, subjects) {
      if (subjects[subject] == 5) students.add(student);
    });
    print('   $subject: ${students.isEmpty ? "нет" : students.join(", ")}');
  });
  print('');

  // 4. Предметы без двоек
  print('4. Предметы без двоек:');
  List<String> noFails = [];
  allSubjects.forEach((subject) {
    bool hasFail = false;
    journal.forEach((_, subjects) {
      if (subjects[subject] == 2) hasFail = true;
    });
    if (!hasFail) noFails.add(subject);
  });
  print('   ${noFails.isEmpty ? "нет" : noFails.join(", ")}\n');

  // 5. Предмет с наибольшим количеством двоек
  print('5. Предмет с наибольшим количеством двоек:');
  String worstSubject = '';
  int maxFails = 0;
  allSubjects.forEach((subject) {
    int count = 0;
    journal.forEach((_, subjects) {
      if (subjects[subject] == 2) count++;
    });
    if (count > maxFails) {
      maxFails = count;
      worstSubject = subject;
    }
  });
  print('   ${maxFails > 0 ? "$worstSubject ($maxFails двоек)" : "Двоек нет"}\n');

  // 6. Студент с наибольшим количеством пятёрок
  print('6. Студент с наибольшим количеством пятёрок:');
  int maxFives = 0;
  List<String> topStudents = [];
  journal.forEach((student, subjects) {
    int count = subjects.values.where((g) => g == 5).length;
    if (count > maxFives) {
      maxFives = count;
      topStudents = [student];
    } else if (count == maxFives && count > 0) {
      topStudents.add(student);
    }
  });
  print('   ${topStudents.isEmpty ? "нет" : topStudents.join(", ")} — $maxFives пятёрок\n');

  // 7. Студенты с оценками ниже 4
  print('7. Студенты с оценками ниже 4:');
  bool found = false;
  journal.forEach((student, subjects) {
    List<String> bad = [];
    subjects.forEach((subject, grade) {
      if (grade < 4) bad.add('$subject ($grade)');
    });
    if (bad.isNotEmpty) {
      print('   $student: ${bad.length} предмет(а) — ${bad.join(", ")}');
      found = true;
    }
  });
  if (!found) print('   У всех оценки 4 и выше');
  print('');

  // 8. Все пары «студент — предмет» с оценкой 5
  print('8. Пары «студент — предмет» с оценкой 5:');
  journal.forEach((student, subjects) {
    subjects.forEach((subject, grade) {
      if (grade == 5) print('   $student — $subject');
    });
  });
}