import 'package:drift/drift.dart';

import 'enums.dart';
import 'loadouts.dart';

class DopeEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get loadoutId => integer().references(Loadouts, #id)();
  RealColumn get distance => real()();
  RealColumn get elevationHold => real()();
  RealColumn get windageHold => real()();
  RealColumn get windSpeed => real().nullable()();
  TextColumn get windDirection =>
      textEnum<WindDirectionClock>().nullable()();
  RealColumn get temperature => real().nullable()();
  RealColumn get pressure => real().nullable()();
  RealColumn get humidity => real().nullable()();
  RealColumn get altitude => real().nullable()();
  TextColumn get source => textEnum<DopeSource>()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get recordedAt => dateTime()();
}
