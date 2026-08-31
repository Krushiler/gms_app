import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:gms_app/data/storage/database/tables/chat_message_dbo.dart';
import 'package:gms_app/domain/models.dart';
import 'package:injectable/injectable.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [ChatMessageDbo])
@singleton
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'gms_app',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.base.resolve('sqlite3.wasm'),
        driftWorker: Uri.base.resolve('drift_worker.dart.js'),
      ),
    );
  }

  Future<void> upsertMessages(Iterable<ChatMessage> messages) async {
    if (messages.isEmpty) return;
    await batch((batch) {
      batch.insertAllOnConflictUpdate(chatMessageDbo, messages.map(_toCompanion).toList());
    });
  }

  Future<void> upsertMessage(ChatMessage message) {
    return into(chatMessageDbo).insertOnConflictUpdate(_toCompanion(message));
  }

  Future<List<ChatMessage>> getConversationMessages(int peerUserId, {int? beforeId, int limit = 50}) async {
    final query = select(chatMessageDbo)
      ..where((t) {
        final withPeer = t.senderId.equals(peerUserId) | t.recipientId.equals(peerUserId);
        if (beforeId != null) {
          return withPeer & t.id.isSmallerThanValue(beforeId);
        }
        return withPeer;
      })
      ..orderBy([(t) => OrderingTerm.desc(t.id)])
      ..limit(limit);

    final rows = await query.get();
    return rows.map(_toDomain).toList();
  }

  Stream<List<ChatMessage>> watchConversationMessages(int peerUserId) {
    final query = select(chatMessageDbo)
      ..where((t) {
        final withPeer = t.senderId.equals(peerUserId) | t.recipientId.equals(peerUserId);
        return withPeer;
      })
      ..orderBy([(t) => OrderingTerm.desc(t.id)]);

    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  ChatMessageDboCompanion _toCompanion(ChatMessage message) {
    return ChatMessageDboCompanion(
      id: Value(message.id),
      senderId: Value(message.senderId),
      recipientId: Value(message.recipientId),
      body: Value(message.body),
      createdAt: Value(message.createdAt),
      senderLogin: Value(message.sender?.login),
      senderUsername: Value(message.sender?.username),
      senderAvatarUrl: Value(message.sender?.avatarUrl),
    );
  }

  ChatMessage _toDomain(ChatMessageDboData row) {
    final hasSender = row.senderLogin != null || row.senderUsername != null || row.senderAvatarUrl != null;
    return ChatMessage(
      id: row.id,
      senderId: row.senderId,
      recipientId: row.recipientId,
      body: row.body,
      createdAt: row.createdAt,
      sender: hasSender
          ? User(
              id: row.senderId,
              login: row.senderLogin ?? '',
              username: row.senderUsername ?? '',
              avatarUrl: row.senderAvatarUrl,
            )
          : null,
    );
  }
}
