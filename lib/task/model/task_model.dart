class TaskModel {
  String id;
  String title;
  String? description;
  bool isCompleted;
  bool isSynced;
  DateTime lastUpdated;
  DateTime? lastSyncedAt;

  TaskModel({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    this.isSynced = false,
    required this.lastUpdated,
    this.lastSyncedAt,
  });
  TaskModel copyWith({
    String? title,
    String? description,
    bool? isCompleted,
    bool? isSynced,
    DateTime? lastUpdated,
    DateTime? lastSyncedAt,
  }) {
    return TaskModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      isSynced: isSynced ?? this.isSynced,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    );
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      isCompleted: json['isCompleted'],
      isSynced: json['isSynced'],
      lastUpdated: DateTime.parse(json['lastUpdated']),
      lastSyncedAt: json['lastSyncedAt'] != null ? DateTime.parse(json['lastSyncedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'isSynced': isSynced,
      'lastUpdated': lastUpdated.toIso8601String(),
      'lastSyncedAt': lastSyncedAt?.toIso8601String(),
    };
  }
}
