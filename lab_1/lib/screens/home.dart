import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import '../widgets/exam_list.dart';

class ExamHomeScreen extends StatefulWidget {
  const ExamHomeScreen({super.key, this.indexNumber = "223313"});

  final String indexNumber;

  @override
  State<ExamHomeScreen> createState() => _ExamHomeScreenState();

}

class _ExamHomeScreenState extends State<ExamHomeScreen> {
 late List<Exam> exams;
  @override
    void initState() {
      super.initState();
      exams = [
        Exam(
          subject_name: "Структурно програмирање",
          exam_date: DateTime(2025, 11, 10, 9, 0),
          locations: ["Лабораторија 2", "Лабораторија 3"],
        ),
        Exam(
          subject_name: "Вовед во компјутерски науки",
          exam_date: DateTime(2025, 11, 17, 14, 0),
          locations: ["Лабораторија 12"],
        ),
        Exam(
          subject_name: "Менаџмент информациски системи",
          exam_date: DateTime(2025, 11, 18, 12, 0),
          locations: ["Лабораторија 215"],
        ),
        Exam(
          subject_name: "Бази на податоци",
          exam_date: DateTime(2025, 11, 19, 8, 0),
          locations: ["Лабораторија 138"],
        ),
        Exam(
          subject_name: "Веројатност и статистика",
          exam_date: DateTime(2025, 11, 19, 17, 0),
          locations: ["Лабораторија 2.2"],
        ),
        Exam(
          subject_name: "Напреден веб дизајн",
          exam_date: DateTime(2025, 11, 8, 14, 0),
          locations: ["Лабораторија 13"],
        ),
        Exam(
          subject_name: "Алгоритми и податочни структури",
          exam_date: DateTime(2025, 11, 11, 8, 0),
          locations: ["Лабораторија 215"],
        ),
        Exam(
          subject_name: "Калкулус",
          exam_date: DateTime(2025, 11, 21, 14, 0),
          locations: ["Лабораторија 12"],
        ),
        Exam(
          subject_name: "Веб програмирање",
          exam_date: DateTime(2025, 11, 21, 17, 0),
          locations: ["Лабораторија 138"],
        ),
        Exam(
          subject_name: "Вовед во наука за податоци",
          exam_date: DateTime(2025, 11, 29, 13, 0),
          locations: ["Лабораторија 215", "Лабораторија 138"],
        ),
      ];
      exams.sort((a, b) => a.exam_date.compareTo(b.exam_date));
    }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Распоред на испити - ${widget.indexNumber}"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ExamList(exams: exams),
          ),
           Container(
            padding: const EdgeInsets.all(16.0),
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.event, color: Color.fromARGB(255, 110, 146, 177)),
                const SizedBox(width: 8),
                Text(
                  "Вкупно испити: ${exams.length}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      )
    );
  }
}