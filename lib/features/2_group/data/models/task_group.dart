class TaskGroup {
  final int? localId;
  final String? remoteId;
  final int ownerLocalId;

  final String name;
  final String? description;
  final int notStartedCount;
  final int ongoingCount;
  final int completedCount;

  final bool isSynced;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;

  TaskGroup({
    this.localId,
    this.remoteId,
    required this.ownerLocalId,

    required this.name,
    this.description,
    this.notStartedCount = 0,
    this.ongoingCount = 0,
    this.completedCount = 0,

    this.isSynced = false,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskGroup.fromMap(Map<String, dynamic> map) {
    return TaskGroup(
      localId: map['local_id'],
      remoteId: map['remote_id'],

      ownerLocalId: map['owner_local_id'],

      name: map['name'],
      description: map['description'],
      notStartedCount: map['not_started_count'] ?? 0,
      ongoingCount: map['ongoing_count'] ?? 0,
      completedCount: map['completed_count'] ?? 0,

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

      'owner_local_id': ownerLocalId,

      'name': name,
      'description': description,
      'not_started_count': notStartedCount,
      'ongoing_count': ongoingCount,
      'completed_count': completedCount,

      'is_synced': isSynced ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  TaskGroup copyWith({
    int? localId,
    String? remoteId,
    int? ownerLocalId,
    String? name,
    String? description,
    int? notStartedCount,
    int? ongoingCount,
    int? completedCount,
    bool? isSynced,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
  }) {
    return TaskGroup(
      localId: localId ?? this.localId,
      remoteId: remoteId ?? this.remoteId,
      ownerLocalId: ownerLocalId ?? this.ownerLocalId,
      name: name ?? this.name,
      description: description ?? this.description,
      notStartedCount: notStartedCount ?? this.notStartedCount,
      ongoingCount: ongoingCount ?? this.ongoingCount,
      completedCount: completedCount ?? this.completedCount,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'TaskGroup(localId: $localId, name: $name, owner: $ownerLocalId)';
  }
}
