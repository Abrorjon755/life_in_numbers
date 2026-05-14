import '../../domain/entities/message_entity.dart';

final class MessageModel {
  const MessageModel({
    required this.messageId,
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.createdAtMillis,
    required this.seen,
  });

  factory MessageModel.fromRtdb(String messageKey, Map<Object?, Object?> raw) {
    final Map<String, Object?> cast = ChatMessageJson.castStringKeyMap(raw) ?? const <String, Object?>{};

    final int millis = ChatMessageJson.asMillis(cast['createdAt']) ?? DateTime.now().millisecondsSinceEpoch;

    return MessageModel(
      messageId: ChatMessageJson.asNonEmptyString(cast['messageId']) ?? messageKey,
      senderId: ChatMessageJson.asNonEmptyString(cast['senderId']) ?? '',
      receiverId: ChatMessageJson.asNonEmptyString(cast['receiverId']) ?? '',
      text: ChatMessageJson.asNonEmptyString(cast['text']) ?? '',
      createdAtMillis: millis,
      seen: cast['seen'] == true || cast['seen'] == 1,
    );
  }

  final String messageId;
  final String senderId;
  final String receiverId;
  final String text;
  final int createdAtMillis;
  final bool seen;

  MessageEntity toEntity() => MessageEntity(
    messageId: messageId,
    senderId: senderId,
    receiverId: receiverId,
    text: text,
    createdAt: .fromMillisecondsSinceEpoch(createdAtMillis),
    seen: seen,
  );
}

final class ChatMessageJson {
  ChatMessageJson._();

  static Map<String, Object?>? castStringKeyMap(Map<Object?, Object?> input) {
    final Map<String, Object?> out = <String, Object?>{};
    for (final MapEntry<Object?, Object?> e in input.entries) {
      out[e.key!.toString()] = e.value;
    }
    return out;
  }

  static String? asNonEmptyString(Object? v) {
    if (v is String && v.isNotEmpty) {
      return v;
    }
    return null;
  }

  static int? asMillis(Object? v) {
    if (v is int) {
      return v;
    }
    if (v is num) {
      return v.round();
    }
    return null;
  }
}
