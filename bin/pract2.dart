import 'dart:io';

void main() {
  List<String> students = ['Иван', 'Мария', 'Петр', 'Анна', 'Елена'];
  List<String> subjects = ['Математика', 'Физика', 'Информатика', 'Химия', 'Литература'];
  
  Map<String, Map<String, int>> grades = {
    'Иван': {'Математика': 5, 'Физика': 4, 'Информатика': 5, 'Химия': 3, 'Литература': 4},
    'Мария': {'Математика': 5, 'Физика': 5, 'Информатика': 5, 'Химия': 5, 'Литература': 5},
    'Петр': {'Математика': 3, 'Физика': 3, 'Информатика': 4, 'Химия': 2, 'Литература': 3},
    'Анна': {'Математика': 4, 'Физика': 4, 'Информатика': 4, 'Химия': 4, 'Литература': 4},
    'Елена': {'Математика': 5, 'Физика': 5, 'Информатика': 4, 'Химия': 5, 'Литература': 3},
  };

  Map<String, List<String>> categories = {'Отличники': [], 'Хорошисты': [], 'Остальные': []};
  Map<int, int> gradeCounts = {2: 0, 3: 0, 4: 0, 5: 0};
  Map<String, List<String>> fivesPerSubject = {};
  Map<String, int> twosPerSubject = {};
  List<String> subjectsWithNoTwos = [];
  Map<String, int> studentFiveCounts = {};
  Map<String, List<String>> studentLowGrades = {};

  for (var student in students) {
    double sum = 0;
    int fiveCount = 0;
    studentLowGrades[student] = [];
    
    for (var subject in subjects) {
      int grade = grades[student]![subject]!;
      sum += grade;
      gradeCounts[grade] = gradeCounts[grade]! + 1;
      
      if (grade == 5) {
        fivesPerSubject.putIfAbsent(subject, () => []).add(student);
        fiveCount++;
      }
      
      if (grade == 2) {
        twosPerSubject[subject] = twosPerSubject[subject] == null ? 1 : twosPerSubject[subject]! + 1;
      }
      
      if (grade < 4) {
        studentLowGrades[student]!.add(subject);
      }
    }
    
    double avg = sum / subjects.length;
    if (avg >= 4.5) {
      categories['Отличники']!.add(student);
    } else if (avg >= 3.5) {
      categories['Хорошисты']!.add(student);
    } else {
      categories['Остальные']!.add(student);
    }
    
    studentFiveCounts[student] = fiveCount;
  }

  for (var subject in subjects) {
    if (!twosPerSubject.containsKey(subject)) {
      subjectsWithNoTwos.add(subject);
    }
  }

  String subjectWithMostTwos = '';
  int maxTwos = 0;
  twosPerSubject.forEach((subject, count) {
    if (count > maxTwos) {
      maxTwos = count;
      subjectWithMostTwos = subject;
    }
  });

  int maxFives = 0;
  studentFiveCounts.forEach((student, count) {
    if (count > maxFives) {
      maxFives = count;
    }
  });

  print('Категории студентов:');
  categories.forEach((category, studentsList) {
    print('$category: ${studentsList.join(', ')}');
  });

  print('\nКоличество оценок:');
  gradeCounts.forEach((grade, count) {
    print('$grade: $count');
  });

  print('\nСтуденты с пятерками по предметам:');
  fivesPerSubject.forEach((subject, studentsList) {
    print('$subject: ${studentsList.join(', ')}');
  });

  print('\nПредметы без двоек: ${subjectsWithNoTwos.join(', ')}');

  print('\nПредмет с наибольшим количеством двоек: $subjectWithMostTwos ($maxTwos)');

  print('\nСтуденты с наибольшим количеством пятерок ($maxFives):');
  studentFiveCounts.forEach((student, count) {
    if (count == maxFives) {
      print('$student ($count)');
    }
  });

  print('\nПредметы с оценкой ниже 4:');
  studentLowGrades.forEach((student, subjectsList) {
    if (subjectsList.isNotEmpty) {
      print('$student: ${subjectsList.length} - ${subjectsList.join(', ')}');
    }
  });

  print('\nПары студент-предмет с пятерками:');
  for (var student in students) {
    for (var subject in subjects) {
      if (grades[student]![subject] == 5) {
        print('$student - $subject');
      }
    }
  }
}