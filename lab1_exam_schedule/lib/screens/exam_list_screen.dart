import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<Exam> exams = [
      Exam(
        subjectName: 'Мобилни информациски системи',
        dateTime: DateTime(2027, 1, 20, 10, 0),
        rooms: ['АМФ', 'Лаб 1'],
      ),
      Exam(
        subjectName: 'Веб програмирање',
        dateTime: DateTime(2027, 1, 18, 12, 0),
        rooms: ['117', '138'],
      ),
      Exam(
        subjectName: 'Софтверско инженерство',
        dateTime: DateTime(2026, 11, 20, 9, 0),
        rooms: ['АМФ'],
      ),
      Exam(
        subjectName: 'Тестирање на софтвер',
        dateTime: DateTime(2027, 1, 25, 11, 30),
        rooms: ['Лаб 2'],
      ),
      Exam(
        subjectName: 'Компјутерски мрежи',
        dateTime: DateTime(2026, 12, 5, 13, 0),
        rooms: ['215'],
      ),
      Exam(
        subjectName: 'Сајбер безбедност',
        dateTime: DateTime(2027, 1, 22, 14, 0),
        rooms: ['Лаб 3', 'Лаб 4'],
      ),
      Exam(
        subjectName: 'Бази на податоци',
        dateTime: DateTime(2027, 1, 28, 10, 30),
        rooms: ['138'],
      ),
      Exam(
        subjectName: 'Вештачка интелигенција',
        dateTime: DateTime(2027, 2, 1, 9, 0),
        rooms: ['АМФ', '117'],
      ),
      Exam(
        subjectName: 'Дискретна математика',
        dateTime: DateTime(2026, 11, 25, 12, 0),
        rooms: ['200'],
      ),
      Exam(
        subjectName: 'Оперативни системи',
        dateTime: DateTime(2027, 2, 5, 13, 30),
        rooms: ['Лаб 1', 'Лаб 2'],
      ),
    ];

    exams.sort(
          (a, b) => a.dateTime.compareTo(b.dateTime),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 233157',
          style: TextStyle(fontSize: 19),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Прикажување на листата со испити
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          return ExamCard(exam: exams[index]);
        },
      ),

      // Беџ со вкупниот број на испити
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            heightFactor: 1,
            child: Chip(
              avatar: const Icon(Icons.assignment),
              label: Text(
                'Вкупно испити: ${exams.length}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              backgroundColor: Colors.indigo.shade100,
            ),
          ),
        ),
      ),
    );
  }
}
