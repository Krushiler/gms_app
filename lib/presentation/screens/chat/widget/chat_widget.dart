import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/presentation/screens/chat/bloc/chat_bloc.dart';
import 'package:gms_app/presentation/theme/app_colors.dart';
import 'package:gms_app/presentation/util/user_style.dart';
import 'package:gms_app/presentation/widgets/app_avatar.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatWidget extends StatefulWidget {
  const ChatWidget({super.key});

  @override
  State<ChatWidget> createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 80) {
      context.read<ChatBloc>().add(const ChatEvent.loadMore());
    }
  }

  void _send() {
    final body = _textController.text;
    if (body.trim().isEmpty) return;
    context.read<ChatBloc>().add(ChatEvent.send(body));
    _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatBloc, ChatState>(
      listenWhen: (previous, current) => previous.feedback != current.feedback && current.feedback != null,
      listener: (context, state) {
        if (state.feedback != null) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.feedback!)));
          context.read<ChatBloc>().add(const ChatEvent.feedbackCleared());
        }
      },
      child: BlocBuilder<ChatBloc, ChatState>(
        builder: (context, state) {
          final friend = state.friend;

          return Scaffold(
            backgroundColor: AppColors.canvas,
            body: Column(
              children: [
                _ChatHeader(friend: friend),
                Expanded(
                  child: _MessagesBody(state: state, scrollController: _scrollController),
                ),
                _Composer(controller: _textController, isSending: state.isSending, onSend: _send),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ChatHeader extends StatelessWidget {
  final User friend;

  const _ChatHeader({required this.friend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(8, MediaQuery.paddingOf(context).top + 8, 20, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.hairline)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.chevron_left_rounded, size: 28, color: AppColors.primary),
          ),
          AppAvatar(initials: friend.initials, color: friend.avatarColor, size: 40, imageUrl: friend.avatarUrl),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  friend.displayName,
                  style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (friend.login.isNotEmpty && friend.login != friend.displayName)
                  Text(
                    '@${friend.login}',
                    style: GoogleFonts.inter(fontSize: 12, color: AppColors.muted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessagesBody extends StatelessWidget {
  final ChatState state;
  final ScrollController scrollController;

  const _MessagesBody({required this.state, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return switch (state.messages) {
      LoadingDataState() => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
      ErrorDataState(:final message) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(color: AppColors.muted),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.read<ChatBloc>().add(const ChatEvent.started()),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      SuccessDataState(:final data) =>
        data.isEmpty
            ? Center(
                child: Text(
                  'Say hello to ${state.friend.displayName}',
                  style: GoogleFonts.inter(color: AppColors.muted),
                ),
              )
            : ListView.builder(
                controller: scrollController,
                reverse: true,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                itemCount: data.length + (state.isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (state.isLoadingMore && index == data.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                        ),
                      ),
                    );
                  }
                  final message = data[index];
                  final isIncoming = message.senderId == state.friend.id;
                  return _MessageBubble(message: message, isIncoming: isIncoming);
                },
              ),
    };
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isIncoming;

  const _MessageBubble({required this.message, required this.isIncoming});

  String _formatTime(DateTime dateTime) {
    final local = dateTime.toLocal();
    final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final minute = local.minute.toString().padLeft(2, '0');
    final period = local.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    final time = _formatTime(message.createdAt);

    return Align(
      alignment: isIncoming ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
        decoration: BoxDecoration(
          color: isIncoming ? Colors.white : AppColors.primary,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isIncoming ? 4 : 16),
            bottomRight: Radius.circular(isIncoming ? 16 : 4),
          ),
          border: isIncoming ? Border.all(color: AppColors.border) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                message.body,
                style: GoogleFonts.inter(fontSize: 15, height: 1.35, color: isIncoming ? AppColors.text : Colors.white),
              ),
            ),
            const SizedBox(height: 4),
            Text(time, style: GoogleFonts.inter(fontSize: 11, color: isIncoming ? AppColors.slate400 : Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  final TextEditingController controller;
  final bool isSending;
  final VoidCallback onSend;

  const _Composer({required this.controller, required this.isSending, required this.onSend});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(12, 10, 12, bottom + 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              style: GoogleFonts.inter(fontSize: 15, color: AppColors.text),
              decoration: InputDecoration(
                hintText: 'Message',
                hintStyle: GoogleFonts.inter(color: AppColors.slate400),
                filled: true,
                fillColor: AppColors.inputFill,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            onPressed: isSending ? null : onSend,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: AppColors.primaryRing,
            ),
            icon: isSending
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Icon(Icons.send_rounded, size: 20),
          ),
        ],
      ),
    );
  }
}
