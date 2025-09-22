class Profiles {
  final int? localId;
  final String? remoteId;

  final String username;
  final String language;
  final String colorTheme;
  final String randomAvatar;

  final bool isSynced;
  final bool isDeleted;
  final String createdAt;
  final String updatedAt;

  Profiles({
    this.localId,
    this.remoteId,

    required this.username,
    required this.language,
    required this.colorTheme,
    required this.randomAvatar,

    this.isSynced = false,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Profiles.fromMap(Map<String, dynamic> map) {
    return Profiles(
      localId: map['local_id'],
      remoteId: map['remote_id'],

      username: map['username'],
      language: map['language'],
      colorTheme: map['color_theme'],
      randomAvatar: map['random_avatar'],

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

      'username': username,
      'language': language,
      'color_theme': colorTheme,
      'random_avatar': randomAvatar,

      'is_synced': isSynced ? 1 : 0,
      'is_deleted': isDeleted ? 1 : 0,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
