import 'package:flutter/material.dart';
import 'grade.dart';

const double breakpoint = 600;

void main() {
  runApp(const GradeApp());
}

class GradeApp extends StatelessWidget {
  const GradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: GradePage());
  }
}

class GradePage extends StatelessWidget {
  const GradePage({super.key});

  final List<Student> items = const [
    Student(name: 'Nok Srisuk', nickname: 'Nok', score: 85),
    Student(name: 'Somchai Jaidee', nickname: 'Chai', score: 79.5),
    Student(
      name: 'Supitcha Wongsakulchaiyaphum Na Ayutthaya',
      score: 49.5,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final avg = average(items);

    return Scaffold(
      appBar: AppBar(title: const Text('Lab L2 · 67113084')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Average: ${avg.toStringAsFixed(1)} · ${gradeFor(avg)}'),
            const SizedBox(height: 16),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  final cards = [
                    for (final s in items) ResultCard(student: s),
                  ];
                  if (box.maxWidth > breakpoint) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final c in cards) Expanded(child: c),
                      ],
                    );
                  }
                  return Column(children: cards);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(child: Text(student.grade)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(student.displayName),
                  Text('Score: ${student.score.toStringAsFixed(1)}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}