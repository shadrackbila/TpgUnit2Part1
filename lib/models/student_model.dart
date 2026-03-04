import 'package:flutter/foundation.dart';

class StudentModel {
  final String name;
  final String currentSubject;
  final List<String> subjects;
  final int currentIndex;
  final Map<String, int> grade;

  StudentModel({
    required this.name,
    required this.currentIndex,
    required this.subjects,
    required this.currentSubject,
    required this.grade,
  });

  StudentModel copyWith({
    String? name,
    String? currentSubject,
    List<String>? subjects,
    int? currentIndex,
    Map<String, int>? grade,
  }) {
    return StudentModel(
      name: name ?? this.name,
      currentIndex: currentIndex ?? this.currentIndex,
      subjects: subjects ?? this.subjects,
      currentSubject: currentSubject ?? this.currentSubject,
      grade: grade ?? this.grade,
    );
  }
}
