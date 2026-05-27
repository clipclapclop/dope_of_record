import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/dope_entries.dart';
import 'tables/enums.dart';
import 'tables/guns.dart';
import 'tables/loads.dart';
import 'tables/loadouts.dart';
import 'tables/range_sessions.dart';
import 'tables/scopes.dart';
import 'tables/shots.dart';

// Re-export enums so generated companion classes resolve them via the
// `package:dope_of_record/db/app_database.dart` import path.
export 'tables/enums.dart' show FirearmCategory, ClickUnit, DopeSource, WindDirectionClock;

part 'app_database.g.dart';

const String dbFileName = 'dope_of_record.sqlite';

@DriftDatabase(tables: [
  Guns,
  Scopes,
  Loads,
  Loadouts,
  DopeEntries,
  RangeSessions,
  Shots,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());
  AppDatabase.withExecutor(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, dbFileName));
    return NativeDatabase.createInBackground(file);
  });
}
