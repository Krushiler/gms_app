import 'dart:async';

import 'package:gms_app/data/api/gms_api.dart';
import 'package:gms_app/data/api/schemas.dart';
import 'package:gms_app/data/storage/database/app_database.dart';
import 'package:gms_app/data/event_bus/message_recieved_event_bus.dart';
import 'package:gms_app/data/ws/events/ws_schema.dart';
import 'package:gms_app/data/ws/ws_api.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/chat_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: ChatRepository)
class ChatRepositoryImpl implements ChatRepository {
  final GmsApi _gmsApi;
  final WsApi _wsApi;
  final AppDatabase _database;
  final MessageRecievedEventBus _messageRecievedEventBus;

  ChatRepositoryImpl(this._gmsApi, this._wsApi, this._database, this._messageRecievedEventBus);

  @override
  Future<List<ChatMessage>> getMessages(int userId, {int? beforeId, int limit = 50}) async {
    try {
      final remote = await _gmsApi.getMessages(userId, beforeId: beforeId, limit: limit);
      await _database.upsertMessages(remote);
      return remote;
    } catch (_) {
      return _database.getConversationMessages(userId, beforeId: beforeId, limit: limit);
    }
  }

  @override
  Future<ChatMessage> sendMessage(int userId, String body) async {
    final sent = await _gmsApi.sendMessage(userId, ChatMessageCreate(body: body));
    await _database.upsertMessage(sent);
    return sent;
  }

  @override
  Stream<ChatMessage> watchIncomingMessages() => _messageRecievedEventBus.watchEvents();

  @override
  Future<ChatMessage> getMessage(int messageId) async {
    final message = await _gmsApi.getMessage(messageId);
    await _database.upsertMessage(message);
    return message;
  }

  @override
  Stream<void> updateMessages() => _wsApi.watchEvents<ChatMessageReceivedEvent>().map((event) async {
    try {
      final message = await getMessage(event.messageId);
      _messageRecievedEventBus.addEvent(message);
    } catch (_) {}
  });

  @override
  Stream<List<ChatMessage>> watchConversationMessages(int userId) => _database.watchConversationMessages(userId);
}
