import 'package:dokie/config/db_provider.dart';
import 'package:dokie/features/2_group/data/models/task_group_member.dart';

class TaskGroupMemberHelper {
  static const String _tableName = 'task_group_members';

  static Future<int> insertMember(TaskGroupMember member) async {
    final db = await DBProvider.database;
    return await db.insert(_tableName, member.toMap());
  }

  static Future<List<TaskGroupMember>> getMembersByGroup(int groupId) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where: 'task_group_id = ?',
      whereArgs: [groupId],
    );
    return List.generate(maps.length, (i) => TaskGroupMember.fromMap(maps[i]));
  }

  static Future<int> deleteMembersByGroup(int groupId) async {
    final db = await DBProvider.database;
    return await db.delete(
      _tableName,
      where: 'task_group_id = ?',
      whereArgs: [groupId],
    );
  }
}
