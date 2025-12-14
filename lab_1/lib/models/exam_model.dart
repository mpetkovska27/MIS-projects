class Exam {
  final String subject_name;
  final DateTime exam_date;
  final List<String> locations;

  Exam({
  required this.subject_name,
  required this.exam_date,
  required this.locations,
});
bool get isPast {
    return exam_date.isBefore(DateTime.now());
  }

  bool get isFuture {
    return exam_date.isAfter(DateTime.now());
  }
}

