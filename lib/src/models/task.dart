class Task {
  final String id;
  final String title;
  final String description;
  final bool isComplete;
  final DateTime timestamp;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.isComplete,
    required this.timestamp,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isComplete,
    DateTime? timestamp,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isComplete: isComplete ?? this.isComplete,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isComplete': isComplete,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      isComplete: json['isComplete'] as bool,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
