class TaskModel {
  final int priority;
  final String title;
  final String description;
  final DateTime date;
   String id;
  TaskModel(
    this.id, {
    required this.priority,
    required this.title,
    required this.description,
    required this.date
    

  });

  Map<String, dynamic> toJson() {
    return {
      'priority': priority,
      'title': title,
      'description': description,
      'date': date.millisecondsSinceEpoch,
      'id':id
     
    };
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
   
      json['id'],
      priority: json['priority'],
      title: json['title'],
      description: json['description'],
      date: DateTime.fromMillisecondsSinceEpoch(json['date']),  
   
    );
  }
}
