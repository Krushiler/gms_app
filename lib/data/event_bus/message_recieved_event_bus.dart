import 'package:gms_app/data/event_bus/base/event_bus.dart';
import 'package:gms_app/domain/models.dart';
import 'package:injectable/injectable.dart';

@singleton
class MessageRecievedEventBus extends EventBus<ChatMessage> {
  MessageRecievedEventBus() : super();
}
