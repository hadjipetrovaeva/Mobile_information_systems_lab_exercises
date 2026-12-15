import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {

    // Пресметување на преостанатото време
    final Duration remaining =
    exam.dateTime.difference(DateTime.now());

    final bool isPast = remaining.isNegative;

    final int days = remaining.inDays;
    final int hours = remaining.inHours % 24;

    final String date =
        '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';

    final String time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            const Icon(
              Icons.school,
              size: 80,
              color: Colors.indigo,
            ),

            const SizedBox(height: 20),

            Text(
              exam.subjectName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: const Text('Датум на испит'),
                    subtitle: Text(date),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.access_time),
                    title: const Text('Време на испит'),
                    subtitle: Text(time),
                  ),

                  const Divider(),

                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text('Простории'),
                    subtitle: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Картичка со преостанатото време
            Card(
              color: isPast
                  ? Colors.red.shade100
                  : Colors.green.shade100,

              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      isPast ? Icons.event_busy : Icons.timer,
                      size: 40,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      isPast
                          ? 'Испитот е поминат'
                          : 'Преостанато време',
                      style: const TextStyle(fontSize: 18),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      isPast
                          ? '0 дена, 0 часа'
                          : '$days дена, $hours часа',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
