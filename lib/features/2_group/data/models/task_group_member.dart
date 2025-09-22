class TaskGroupMember {
  final int? localId;
  final String? remoteId;
  final int taskGroupLocalId;
  final int profileLocalId;

  final String role;

  final bool isSynced;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;

  TaskGroupMember({
    this.localId,
    this.remoteId,
    required this.taskGroupLocalId,
    required this.profileLocalId,

    required this.role,

    this.isSynced = false,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskGroupMember.fromMap(Map<String, dynamic> map) {
    return TaskGroupMember(
      localId: map['local_id'],
      remoteId: map['remote_id'],
      taskGroupLocalId: map['task_group_local_id'],
      profileLocalId: map['profile_local_id'],

      role: map['role'],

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
      'profile_local_id': profileLocalId,

      'role': role,

      'is_synced': isSynced ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
