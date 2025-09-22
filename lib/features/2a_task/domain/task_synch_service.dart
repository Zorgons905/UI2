import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:sqflite/sqflite.dart';

class TaskSyncService {
  final SupabaseClient supabase;
  final Database db;

  TaskSyncService(this.supabase, this.db);

  Future<void> syncTaskRow(Map<String, dynamic> row) async {
    final payload = {
      'name': row['name'],
      'note': row['note'],
      'date': row['date'],
      'time': row['time'],
      'progress': row['progress'],
      'reminder_minutes': row['reminderMinutes'],
      'repeat_type': row['repeatType'],
      'task_group_id': row['taskGroupId'],
      'is_deleted': row['isDeleted'],
      'created_at': row['createdAt'],
      'updated_at': row['updatedAt'],
    };

    if (row['remote_id'] == null) {
      final response =
          await supabase
              .from('task')
              .insert(payload)
              .select('id, updated_at')
              .single();

      await db.update(
        'task',
        {
          'remote_id': response['id'],
          'is_synced': 1,
          'updated_at': response['updated_at'],
        },
        where: 'id = ?',
        whereArgs: [row['id']],
      );
    } else {
      final response =
          await supabase
              .from('task')
              .update(payload)
              .eq('id', row['remote_id'])
              .select('updated_at')
              .single();

      await db.update(
        'task',
        {'is_synced': 1, 'updated_at': response['updated_at']},
        where: 'id = ?',
        whereArgs: [row['id']],
      );
    }
  }

  Future<void> syncPendingTasks() async {
    final unsyncedRows = await db.query('task', where: 'is_synced = 0');

    for (final row in unsyncedRows) {
      try {
        await syncTaskRow(row);
      } catch (e) {
        debugPrint('❌ Gagal sync row ${row['id']}: $e');
      }
    }
  }
}
