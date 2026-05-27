import 'package:drift/drift.dart';

import 'guns.dart';
import 'loads.dart';
import 'scopes.dart';

class Loadouts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get gunId => integer().references(Guns, #id)();
  IntColumn get scopeId =>
      integer().nullable().references(Scopes, #id)();
  IntColumn get loadId => integer().references(Loads, #id)();
  RealColumn get sightHeight => real()();
  RealColumn get zeroDistance => real()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
