class Task {
  final String title;       
  final String? description; 
  final bool isFavorite;    
  final bool isDone;         

  const Task({
    required this.title,
    this.description,
    this.isFavorite = false,
    this.isDone = false,
  });

  
  Task copyWith({
    String? title,
    String? description,
    bool? isFavorite,
    bool? isDone,
  }) {
    return Task(
      title: title ?? this.title,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
      isDone: isDone ?? this.isDone,
    );
  }

 
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'isFavorite': isFavorite,
      'isDone': isDone,
    };
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      description: json['description'],
      isFavorite: json['isFavorite'] ?? false,
      isDone: json['isDone'] ?? false,
    );
  }
}
