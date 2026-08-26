part of 'chat_bloc.dart';

@freezed
sealed class ChatEvent with _$ChatEvent {
  const factory ChatEvent.started() = _Started;

  const factory ChatEvent.loadMore() = _LoadMore;

  const factory ChatEvent.send(String body) = _Send;

  const factory ChatEvent.messageReceived(ChatMessage message) = _MessageReceived;

  const factory ChatEvent.feedbackCleared() = _FeedbackCleared;

  const factory ChatEvent.messagesChanged(List<ChatMessage> messages) = _MessagesChanged;
}
