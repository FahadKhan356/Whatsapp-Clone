import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';

class MessageReplay {
  final String repliedMessage;
  final bool isme;
  final MessageEnum replayMessageType;

  MessageReplay(this.repliedMessage, this.isme, this.replayMessageType);
}

var messageReplayProvider = StateProvider<MessageReplay?>((ref) => null);
