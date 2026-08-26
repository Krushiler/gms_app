import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gms_app/domain/models.dart';
import 'package:gms_app/presentation/screens/chat/bloc/chat_bloc.dart';
import 'package:gms_app/presentation/screens/chat/widget/chat_widget.dart';

class ChatScreen extends StatelessWidget {
  final User friend;

  const ChatScreen({super.key, required this.friend});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatBloc(friend: friend)..add(const ChatEvent.started()),
      child: const ChatWidget(),
    );
  }
}
