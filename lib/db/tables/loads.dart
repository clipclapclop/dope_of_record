import 'package:drift/drift.dart';

class Loads extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get caliber => text()();
  RealColumn get bulletWeight => real()();
  RealColumn get bulletDiameter => real().nullable()();
  RealColumn get muzzleVelocity => real()();
  RealColumn get bcG1 => real().nullable()();
  RealColumn get bcG7 => real().nullable()();
  TextColumn get manufacturer => text().nullable()();
  TextColumn get lotNumber => text().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
