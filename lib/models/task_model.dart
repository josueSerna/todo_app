class TaskModel {
  final String title;
  final String subtitle;
  final String description;
  final DateTime creationDate;
  final DateTime? editDate;

  TaskModel({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.creationDate,
    this.editDate
  });
}
