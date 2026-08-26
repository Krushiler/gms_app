import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/domain/repositories/chat_repository.dart';
import 'package:gms_app/presentation/util/app_bloc.dart';

part 'chat_bloc.freezed.dart';
part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> with AppBloc {
  late final ChatRepository _chatRepository = inject();

  static const _pageSize = 50;

  ChatBloc({required User friend}) : super(ChatState(friend: friend)) {
    on<_Started>(_onStarted);
    on<_LoadMore>(_onLoadMore);
    on<_Send>(_onSend);
    on<_FeedbackCleared>((event, emit) => emit(state.copyWith(feedback: null)));
    on<_MessagesChanged>(_onMessagesChanged);

    subscribe(_chatRepository.watchConversationMessages(friend.id), (messages) {
      add(ChatEvent.messagesChanged(messages));
    });
  }

  Future<void> _onStarted(_Started event, Emitter<ChatState> emit) async {
    emit(state.copyWith(messages: const LoadingDataState(), feedback: null));
    try {
      final page = await _chatRepository.getMessages(state.friend.id, limit: _pageSize);
      emit(state.copyWith(messages: SuccessDataState(page), hasMore: page.length >= _pageSize));
    } catch (e) {
      emit(state.copyWith(messages: ErrorDataState(_errorMessage(e))));
    }
  }

  void _onMessagesChanged(_MessagesChanged event, Emitter<ChatState> emit) {
    if (event.messages.isNotEmpty) emit(state.copyWith(messages: SuccessDataState(event.messages)));
  }

  Future<void> _onLoadMore(_LoadMore event, Emitter<ChatState> emit) async {
    final current = state.messages;
    if (current is! SuccessDataState<List<ChatMessage>>) return;
    if (!state.hasMore || state.isLoadingMore || current.data.isEmpty) return;

    emit(state.copyWith(isLoadingMore: true, feedback: null));
    try {
      final oldestId = current.data.first.id;
      final page = await _chatRepository.getMessages(state.friend.id, beforeId: oldestId, limit: _pageSize);
      final older = page.reversed.toList();
      emit(
        state.copyWith(
          isLoadingMore: false,
          hasMore: page.length >= _pageSize,
          messages: SuccessDataState([...older, ...current.data]),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, feedback: _errorMessage(e)));
    }
  }

  Future<void> _onSend(_Send event, Emitter<ChatState> emit) async {
    final body = event.body.trim();
    if (body.isEmpty || state.isSending) return;

    emit(state.copyWith(isSending: true, feedback: null));
    try {
      final sent = await _chatRepository.sendMessage(state.friend.id, body);
      final current = state.messages;
      final existing = current is SuccessDataState<List<ChatMessage>> ? current.data : <ChatMessage>[];
      final next = _appendUnique(existing, sent);
      emit(state.copyWith(isSending: false, messages: SuccessDataState(next)));
    } catch (e) {
      emit(state.copyWith(isSending: false, feedback: _errorMessage(e)));
    }
  }

  List<ChatMessage> _appendUnique(List<ChatMessage> existing, ChatMessage message) {
    if (existing.any((m) => m.id == message.id)) return existing;
    return [...existing, message];
  }

  String _errorMessage(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map && data['detail'] is String) {
        return data['detail'] as String;
      }
    }
    return error.toString();
  }
}
