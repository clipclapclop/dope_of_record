import 'package:drift/drift.dart';

import 'loadouts.dart';
import 'range_sessions.dart';

class Shots extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get sessionId => integer().references(RangeSessions, #id)();
  IntColumn get loadoutId => integer().references(Loadouts, #id)();
  RealColumn get distance => real()();
  RealColumn get elevationHold => real().nullable()();
  RealColumn get windageHold => real().nullable()();
  RealColumn get impactOffsetVertical => real().nullable()();
  RealColumn get impactOffsetHorizontal => real().nullable()();
  BoolColumn get hit => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get firedAt => dateTime()();
}
