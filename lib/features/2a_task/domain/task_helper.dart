import '../data/models/task.dart';
import '../../../config/db_provider.dart';

class TaskHelper {
  static const String _tableName = 'task';

  // Insert task
  static Future<int> insertTask(Task task) async {
    final db = await DBProvider.database;
    return await db.insert(_tableName, task.toMap());
  }

  // Get all tasks
  static Future<List<Task>> getTasks({String? orderBy}) async {
    final db = await DBProvider.database;
    final maps = await db.query(_tableName, orderBy: orderBy);

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Get task by ID (pakai local_id)
  static Future<Task?> getTaskById(int? id) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where: 'local_id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isNotEmpty) {
      return Task.fromMap(maps.first);
    }
    return null;
  }

  // Get tasks by group ID (pakai task_group_local_id)
  static Future<List<Task>> getTasksByGroup(
    int? groupId, {
    String? orderBy,
  }) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where: 'task_group_local_id = ?',
      whereArgs: [groupId],
      orderBy: orderBy,
    );

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Update task
  static Future<int> updateTask(Task task) async {
    final db = await DBProvider.database;
    return await db.update(
      _tableName,
      task.toMap(),
      where: 'local_id = ?',
      whereArgs: [task.localId],
    );
  }

  // Update only progress
  static Future<int> updateTaskProgress(int? id, int progress) async {
    final db = await DBProvider.database;
    return await db.update(
      _tableName,
      {'progress': progress},
      where: 'local_id = ?',
      whereArgs: [id],
    );
  }

  // Delete task
  static Future<int> deleteTask(int? id) async {
    final db = await DBProvider.database;
    return await db.delete(_tableName, where: 'local_id = ?', whereArgs: [id]);
  }

  // Get tasks by progress
  static Future<List<Task>> getTasksByProgress(
    int progress, {
    String? orderBy,
  }) async {
    final db = await DBProvider.database;
    String whereClause;

    if (progress == 0) {
      whereClause = 'progress = 0';
    } else if (progress == 100) {
      whereClause = 'progress = 100';
    } else {
      whereClause = 'progress > 0 AND progress < 100';
    }

    final maps = await db.query(
      _tableName,
      where: whereClause,
      orderBy: orderBy,
    );

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Get tasks by date range
  static Future<List<Task>> getTasksByDateRange(
    String startDate,
    String endDate, {
    String? orderBy,
  }) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where: 'date BETWEEN ? AND ?',
      whereArgs: [startDate, endDate],
      orderBy: orderBy,
    );

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Get overdue tasks
  static Future<List<Task>> getOverdueTasks({String? orderBy}) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where:
          'datetime(date || " " || time) < datetime("now", "+7 hours") AND progress < 100',
      orderBy: orderBy,
    );

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Get today's tasks
  static Future<List<Task>> getTodayTasks({String? orderBy}) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where: 'date = date("now", "+7 hours")',
      orderBy: orderBy,
    );

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Get upcoming tasks
  static Future<List<Task>> getUpcomingTasks({
    int days = 7,
    String? orderBy,
  }) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where:
          'date BETWEEN date("now", "+7 hours") AND date("now", "+7 hours", "+$days days")',
      orderBy: orderBy ?? 'date ASC, time ASC',
    );

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  // Search tasks by name or note
  static Future<List<Task>> searchTasks(String query, {String? orderBy}) async {
    final db = await DBProvider.database;
    final maps = await db.query(
      _tableName,
      where: 'name LIKE ? OR note LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: orderBy,
    );

    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }
}
