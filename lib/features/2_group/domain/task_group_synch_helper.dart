import 'package:sqflite/sqflite.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TaskGroupSyncHelper {
  final SupabaseClient supabase;
  final Database db; // SQLite instance

  TaskGroupSyncHelper({required this.supabase, required this.db});

  Future<void> syncToRemote() async {
    final unsyncedRows = await db.query(
      'task_group',
      where: 'is_synced = ?',
      whereArgs: [0],
    );

    for (final row in unsyncedRows) {
      if (row['remote_id'] == null) {
        final response =
            await supabase
                .from('task_group')
                .insert({
                  'task_name': row['task_name'],
                  'task_desc': row['task_desc'],
                  'created_at': row['created_at'],
                  'updated_at': row['updated_at'],
                })
                .select()
                .single();

        await db.update(
          'task_groups',
          {
            'remote_id': response['id'],
            'is_synced': 1,
            'updated_at': DateTime.now().toIso8601String(),
          },
          where: 'id = ?',
          whereArgs: [row['id']],
        );
      } else {
        final response =
            await supabase
                .from('task_groups')
                .update({
                  'task_name': row['task_name'],
                  'task_desc': row['task_desc'],
                  'updated_at': row['updated_at'],
                })
                .eq('id', row['remote_id']!)
                .select()
                .maybeSingle();

        if (response != null) {
          await db.update(
            'task_groups',
            {'is_synced': 1},
            where: 'id = ?',
            whereArgs: [row['id']],
          );
        }
      }
    }
  }

  /// Sync remote -> lokal
  Future<void> syncFromRemote() async {
    final lastSync = await _getLastSyncTime();

    final rows = await supabase
        .from('task_groups')
        .select()
        .gte('updated_at', lastSync);

    for (final remoteRow in rows) {
      final localRow = await db.query(
        'task_groups',
        where: 'remote_id = ?',
        whereArgs: [remoteRow['id']],
      );

      if (localRow.isEmpty) {
        // INSERT lokal
        await db.insert('task_groups', {
          'remote_id': remoteRow['id'],
          'task_name': remoteRow['task_name'],
          'task_desc': remoteRow['task_desc'],
          'created_at': remoteRow['created_at'],
          'updated_at': remoteRow['updated_at'],
          'is_synced': 1,
        });
      } else {
        // UPDATE lokal
        await db.update(
          'task_groups',
          {
            'task_name': remoteRow['task_name'],
            'task_desc': remoteRow['task_desc'],
            'updated_at': remoteRow['updated_at'],
            'is_synced': 1,
          },
          where: 'remote_id = ?',
          whereArgs: [remoteRow['id']],
        );
      }
    }

    await _setLastSyncTime(DateTime.now().toIso8601String());
  }

  /// Jalankan dua arah
  Future<void> syncAll() async {
    await syncToRemote();
    await syncFromRemote();
  }

  Future<String> _getLastSyncTime() async {
    // misal ambil dari table metadata lokal
    final res = await db.query(
      'sync_metadata',
      where: 'table_name = ?',
      whereArgs: ['task_groups'],
    );
    if (res.isEmpty) return '1970-01-01T00:00:00Z';
    return res.first['last_sync'] as String;
  }

  Future<void> _setLastSyncTime(String time) async {
    await db.insert('sync_metadata', {
      'table_name': 'task_groups',
      'last_sync': time,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
