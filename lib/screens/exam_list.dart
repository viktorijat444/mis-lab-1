import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_badge.dart';

class ExamList extends StatelessWidget{

  ExamList({super.key});

  final List<Exam> exams =[
    Exam(subject: "Бази на податоци", dateTime: DateTime(2025, 11, 19, 9, 0), rooms: ["301", "302"]),
    Exam(subject: "Оперативни системи", dateTime: DateTime(2025, 9, 5, 12, 0), rooms: ["210"]),
    Exam(subject: "Алгоритми и податочни структури", dateTime: DateTime(2025, 6, 23, 10, 0), rooms: ["105"]),
    Exam(subject: "Компјутерски мрежи и безбедност", dateTime: DateTime(2025, 1, 25, 9, 0), rooms: ["220"]),
    Exam(subject: "Структурно програмирање", dateTime: DateTime(2025, 1, 28, 8, 0), rooms: ["101"]),
    Exam(subject: "Математика 3", dateTime: DateTime(2025, 11, 16, 13, 0), rooms: ["303"]),
    Exam(subject: "Веб програмирање", dateTime: DateTime(2025, 2, 5, 11, 0), rooms: ["405"]),
    Exam(subject: "Мобилни информациски системи", dateTime: DateTime(2025, 12, 14, 9, 30), rooms: ["310"]),
    Exam(subject: "Математика 2", dateTime: DateTime(2025, 11, 15, 10, 0), rooms: ["208"]),
    Exam(subject: "Вештачка интелигенција", dateTime: DateTime(2025, 9, 10, 16, 30), rooms: ["407"]),
    Exam(subject: "Вовед во науката на податоците", dateTime: DateTime(2025, 11, 21, 9, 0), rooms: ["215"]),
    Exam(subject: "Напредно програмирање", dateTime: DateTime(2025, 11, 23, 11, 0), rooms: ["409"]),
    Exam(subject: "Дизајн и архитектура на софтвер", dateTime: DateTime(2025, 11, 19, 10, 0), rooms: ["306"]),
    Exam(subject: "Сајбер безбедност", dateTime: DateTime(2025, 3, 4, 12, 30), rooms: ["312"]),
    Exam(subject: "Е-Влада", dateTime: DateTime(2025, 3, 8, 9, 30), rooms: ["405"])

  ];

  

  @override
Widget build(BuildContext context) {
  exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  
  return Scaffold(
    appBar: AppBar(
      title: const Text("Распоред за испити - 231140"),
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
    ),
    body: Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: exams.length,
            itemBuilder: (context, index) {
              final exam = exams[index];
              return ExamCard(exam: exam);
            },
          ),
        ),
        ExamBadge(totalExams: exams.length),
      ],
    ),
  );
}
}