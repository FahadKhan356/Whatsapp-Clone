import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:whatsapp_clone_responsive/commons/provider/Messagereplay.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';

class Messagemodel {
  final String senderId;
  final String recieverId;
  final String text;
  final String messageId;
  final DateTime timeSent;
  final MessageEnum type;
  final bool isSeen;
  final String repliedMessage;
  final String repliedto;
  final MessageEnum repliedMessageType;
  MessageReplay? messageReplay;

  Messagemodel({
    required this.senderId,
    required this.recieverId,
    required this.text,
    required this.messageId,
    required this.timeSent,
    required this.type,
    required this.isSeen,
    required this.repliedMessage,
    required this.repliedMessageType,
    required this.repliedto,
  });

//toMap
  Map<String, dynamic> toMap() {
    return {
      'senderId': senderId,
      'recieverId': recieverId,
      'text': text,
      'messageId': messageId,
      'timeSent': timeSent,
      'type': type.type,
      'isSeen': isSeen,
      'repliedMessage': repliedMessage,
      'repliedto': repliedto,
      'repliedMessageType': repliedMessageType.type,
    };
  }

//fromMap
  factory Messagemodel.fromMap(Map<String, dynamic> map) => Messagemodel(
        senderId: map['senderId'] ?? '',
        recieverId: map['recieverId'] ?? '',
        text: map['text'] ?? '',
        messageId: map['messageId'] ?? '',
        timeSent: (map['timeSent'] as Timestamp?)?.toDate() ?? DateTime.now(),
        //(map['timeSent'] != null)
        //     ? DateTime.fromMillisecondsSinceEpoch(map['timeSent'])
        //     : DateTime.now(),
        type: (map['type'] as String).toEnum(),
        isSeen: map['isSeen'],
        repliedMessage: map['repliedMessage'] ?? '',
        repliedto: map['repliedto'] ?? '',
        repliedMessageType: (map['repliedMessageType'] as String).toEnum(),
      );
}
