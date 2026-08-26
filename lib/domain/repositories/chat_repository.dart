import 'package:gms_app/domain/models.dart';

abstract interface class ChatRepository {
  Future<List<ChatMessage>> getMessages(int userId, {int? beforeId, int limit = 50});

  Future<ChatMessage> sendMessage(int userId, String body);

  Stream<ChatMessage> watchIncomingMessages();

  Future<ChatMessage> getMessage(int messageId);

  Stream<void> updateMessages();

  Stream<List<ChatMessage>> watchConversationMessages(int userId);
}
