class TaskAttachment {
  final int? localId;
  final String? remoteId;
  final int taskLocalId;

  final String name;
  final String link;

  final bool isSynced;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;

  TaskAttachment({
    this.localId,
    this.remoteId,

    required this.taskLocalId,

    required this.name,
    required this.link,

    this.isSynced = false,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskAttachment.fromMap(Map<String, dynamic> map) {
    return TaskAttachment(
      localId: map['local_id'],
      remoteId: map['remote_id'],

      taskLocalId: map['task_local_id'],

      name: map['name'],
      link: map['link'],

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

      'task_local_id': taskLocalId,

      'name': name,
      'link': link,

      'is_synced': isSynced ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
