import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetail extends StatelessWidget{
  final Exam exam;

  const ExamDetail({super.key, required this.exam});

  String timeRemaining(DateTime examDate) {
    final now = DateTime.now();
    if (examDate.isBefore(now)) {
      return "Испитот е поминат";
    }

    final difference = examDate.difference(now);
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return "$days дена, $hours часа";
  }

  @override
  Widget build(BuildContext context){
    final dateTime = exam.dateTime;
    final dateFormatted = "${dateTime.day}.${dateTime.month}.${dateTime.year}";
    final timeFormatted =
        "${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}";

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.school, color: Colors.blue, size: 48),
                const SizedBox(width: 10),
                Text(
                  exam.subject,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calendar_today, color: Colors.green, size: 22),
                const SizedBox(width: 8),
                Text("Датум: $dateFormatted"),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.access_time, color: Colors.orange, size: 22),
                const SizedBox(width: 8),
                Text("Време: $timeFormatted"),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on, color: Colors.red, size: 22),
                const SizedBox(width: 8),
                Text("Простории: ${exam.rooms.join(", ")}"),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.timer, color: Colors.purple, size: 22),
                const SizedBox(width: 8),
                Text(
                  "Време до испитот: ${timeRemaining(exam.dateTime)}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}