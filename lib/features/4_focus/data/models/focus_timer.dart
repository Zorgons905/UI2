class FocusTimer {
  final int? id;
  final String name;
  final int focusTime;
  final int breakTime;
  final int section;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;

  FocusTimer({
    this.id,
    required this.name,
    required this.focusTime,
    required this.breakTime,
    required this.section,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FocusTimer.fromMap(Map<String, dynamic> map) {
    return FocusTimer(
      id: map['id'],
      name: map['name'],
      focusTime: map['focus_time'],
      breakTime: map['break_time'],
      section: map['section'],
      isDeleted: map['is_deleted'] == 1,
      updatedAt: map['updated_at'],
      createdAt: map['created_at'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'focus_time': focusTime,
      'break_time': breakTime,
      'section': section,
      'is_deleted': isDeleted ? 1 : 0,
      'updated_at': updatedAt,
      'created_at': createdAt,
    };
  }

  String get formattedFocusTimeValue {
    if (focusTime >= 60) {
      final int hours = focusTime ~/ 60;
      final int minutes = focusTime % 60;
      if (minutes == 0) {
        return '$hours h';
      }
      return '$hours h $minutes min';
    }
    return '$focusTime min';
  }

  String get formattedBreakTimeValue {
    return '$breakTime min';
  }

  String get formattedSectionTimeValue {
    return '$section intervals';
  }
}
