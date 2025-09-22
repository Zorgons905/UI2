class Task {
  final int? localId;
  final String? remoteId;
  final int taskGroupLocalId;
  final String? taskGroupRemoteId;

  final String name;
  final String? note;

  final String date;
  final String time;
  final bool militaryFormat;
  final int progress;

  final int? reminderMinutes;
  final String? repeatType;

  final bool isSynced;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;

  Task({
    this.localId,
    this.remoteId,
    required this.taskGroupLocalId,
    this.taskGroupRemoteId,

    required this.name,
    this.note,

    required this.date,
    required this.time,
    this.militaryFormat = true,
    this.progress = 0,
    this.reminderMinutes = 1440,
    this.repeatType = "none",

    this.isSynced = false,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      localId: map['local_id'],
      remoteId: map['remote_id'],
      taskGroupLocalId: map['task_group_local_id'],

      name: map['name'],
      note: map['note'],

      date: map['date'],
      time: map['time'],
      militaryFormat: map['military_format'],
      progress: map['progress'],
      reminderMinutes: map['reminder_minutes'],
      repeatType: map['repeat_type'],

      isSynced: map['is_synced'] == 1,
      isDeleted: map['is_deleted'] == 1,
      createdAt: map['created_at'],
      updatedAt: map['updated_at'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'local_id': localId,
      'remote_id': remoteId,
      'task_group_local_id': taskGroupLocalId,

      'name': name,
      'note': note,

      'date': date,
      'time': time,
      'military_format': militaryFormat,
      'progress': progress,
      'reminder_minutes': reminderMinutes,
      'repeat_type': repeatType,

      'is_synced': isSynced ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
