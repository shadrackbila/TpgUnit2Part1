import 'package:flutter/material.dart';
import 'package:m1/models/student_model.dart';

class StudentViewModel extends ChangeNotifier {
  StudentModel _student = StudentModel(
    name: "Mpho",
    currentIndex: 0,
    subjects: ["TPG316C", "SOD16C", "CMN316C", "ITS316C"],
    currentSubject: "TPG316C",
    grade: {"TPG316C": 0, "SOD16C": 0, "CMN316C": 0, "ITS316C": 0},
  );

  String get name => _student.name;
  String get currentSubject => _student.currentSubject;
  int get currentIndex => _student.currentIndex;
  Map<String, int> get grade => _student.grade;
  List<String> get subjects => _student.subjects;

  void changeSubject() {
    int newIndex = (_student.currentIndex + 1) % _student.subjects.length;
    String newSubject = _student.subjects[newIndex];

    _student = _student.copyWith(
      currentIndex: newIndex,
      currentSubject: newSubject,
    );

    notifyListeners();
  }

  void addGrade() {
    int currentGrade = _student.grade[_student.currentSubject]!;

    if (currentGrade >= 100) return;

    _student = _student.copyWith(
      grade: {..._student.grade, _student.currentSubject: currentGrade + 1},
    );

    notifyListeners();
  }

  void subtractGrade() {
    int currentGrade = _student.grade[_student.currentSubject]!;

    if (currentGrade <= 0) return;

    _student = _student.copyWith(
      grade: {..._student.grade, _student.currentSubject: currentGrade - 1},
    );

    notifyListeners();
  }
}
