
class TaskModel {
  final String id;
  final String title;
  final String description;
  final String date;
  final String time;
  final String priority;
  final String category;
  final bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    this.description = '',
    required this.date,
    required this.time,
    this.priority = 'Medium',
    this.category = 'General',
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'time': time,
      'priority': priority,
      'category': category,
      'isCompleted': isCompleted,
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      priority: json['priority'] ?? 'Medium',
      category: json['category'] ?? 'General',
      isCompleted: json['isCompleted'] ?? false,
    );
  }

  TaskModel copyWith({
    String? title,
    String? description,
    String? date,
    String? time,
    String? priority,
    String? category,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      time: time ?? this.time,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
