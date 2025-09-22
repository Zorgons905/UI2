import 'package:timezone/timezone.dart';

class AppNotification {
  final int? localId;
  final String? remoteId;
  final int taskLocalId;

  final String notificationType;
  final DateTime scheduledTime;
  final String title;
  final String body;

  final bool isSent;
  final bool isRead;
  final bool isSynced;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;

  AppNotification({
    this.localId,
    this.remoteId,
    required this.taskLocalId,

    required this.notificationType,
    required this.scheduledTime,
    required this.title,
    required this.body,

    this.isSent = false,
    this.isRead = false,
    this.isSynced = false,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AppNotification.fromMap(Map<String, dynamic> map) {
    return AppNotification(
      localId: map['local_id'],
      remoteId: map['remote_id'],
      taskLocalId: map['task_local_id'],

      notificationType: map['notification_type'],
      scheduledTime: map['scheduled_time'],
      title: map['title'],
      body: map['body'],

      isSent: map['is_sent'] == 1,
      isRead: map['is_read'] == 1,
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

      'notification_type': notificationType,
      'scheduled_time': scheduledTime,
      'title': title,
      'body': body,

      'is_sent': isSent ? 1 : 0,
      'is_read': isRead ? 1 : 0,
      'is_synced': isSynced ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  AppNotification copyWith({
    int? localId,
    String? remoteId,
    int? taskLocalId,
    String? notificationType,
    DateTime? scheduledTime,
    String? title,
    String? body,
    bool? isSent,
    bool? isRead,
    bool? isSynced,
    bool? isDeleted,
    String? createdAt,
    String? updatedAt,
  }) {
    return AppNotification(
      localId: localId ?? this.localId,
      remoteId: remoteId ?? this.remoteId,
      taskLocalId: taskLocalId ?? this.taskLocalId,
      notificationType: notificationType ?? this.notificationType,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      title: title ?? this.title,
      body: body ?? this.body,
      isSent: isSent ?? this.isSent,
      isRead: isRead ?? this.isRead,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'AppNotification{id: $localId, taskId: $taskLocalId, notificationType: $notificationType, scheduledTime: $scheduledTime, title: $title, body: $body, isSent: $isSent, isRead: $isRead, createdAt: $createdAt, updatedAt: $updatedAt}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppNotification &&
          runtimeType == other.runtimeType &&
          localId == other.localId &&
          taskLocalId == other.taskLocalId &&
          notificationType == other.notificationType;

  @override
  int get hashCode =>
      localId.hashCode ^ taskLocalId.hashCode ^ notificationType.hashCode;

  static const String threeDays = '3_days';
  static const String oneDay = '1_day';
  static const String sixHours = '6_hours';
  static const String threeHours = '3_hours';

  static List<String> get allNotificationTypes => [
    threeDays,
    oneDay,
    sixHours,
    threeHours,
  ];

  String get readableNotificationType {
    switch (notificationType) {
      case threeDays:
        return '3 Days Before';
      case oneDay:
        return '1 Day Before';
      case sixHours:
        return '6 Hours Before';
      case threeHours:
        return '3 Hours Before';
      default:
        return notificationType;
    }
  }

  bool get shouldSendNow {
    return !isSent && DateTime.now().isAfter(scheduledTime);
  }

  Duration get timeUntilNotification {
    return scheduledTime.difference(DateTime.now());
  }

  bool get isOverdue {
    return !isSent && DateTime.now().isAfter(scheduledTime);
  }
}
