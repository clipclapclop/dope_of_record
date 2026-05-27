import 'package:drift/drift.dart';

import 'enums.dart';

class RangeSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get location => text().nullable()();
  RealColumn get temperature => real().nullable()();
  RealColumn get pressure => real().nullable()();
  RealColumn get humidity => real().nullable()();
  RealColumn get altitude => real().nullable()();
  RealColumn get windSpeed => real().nullable()();
  TextColumn get windDirection =>
      textEnum<WindDirectionClock>().nullable()();
  TextColumn get notes => text().nullable()();
}
