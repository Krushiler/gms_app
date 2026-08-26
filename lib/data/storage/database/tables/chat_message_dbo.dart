import 'package:drift/drift.dart';

class ChatMessageDbo extends Table {
  IntColumn get id => integer()();
  IntColumn get senderId => integer()();
  IntColumn get recipientId => integer()();
  TextColumn get body => text().withLength(min: 1, max: 4000)();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get senderLogin => text().nullable()();
  TextColumn get senderUsername => text().nullable()();
  TextColumn get senderAvatarUrl => text().nullable()();

  @override
  String get tableName => 'chat_messages';

  @override
  Set<Column> get primaryKey => {id};
}
