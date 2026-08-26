part of 'chat_bloc.dart';

@freezed
sealed class ChatState with _$ChatState {
  const factory ChatState({
    required User friend,
    @Default(LoadingDataState()) DataState<List<ChatMessage>> messages,
    @Default(true) bool hasMore,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isSending,
    String? feedback,
  }) = _ChatState;
}
