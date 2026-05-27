import 'package:drift/drift.dart';

import 'enums.dart';

class Scopes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get manufacturer => text().nullable()();
  TextColumn get model => text().nullable()();
  TextColumn get clickUnit => textEnum<ClickUnit>()();
  RealColumn get clickValue => real()();
  RealColumn get magnificationMin => real().nullable()();
  RealColumn get magnificationMax => real().nullable()();
  TextColumn get reticle => text().nullable()();
  RealColumn get objectiveDiameter => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
