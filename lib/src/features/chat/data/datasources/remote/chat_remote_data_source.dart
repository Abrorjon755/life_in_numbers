import 'dart:async';

import 'package:firebase_database/firebase_database.dart';

import '../../../../../core/firebase/realtime_database_service.dart';
import '../../../domain/utils/chat_id.dart';
import '../../models/chat_model.dart';
import '../../models/message_model.dart';

final class ChatRemoteDataSource {
  ChatRemoteDataSource({required RealtimeDatabaseService database}) : _database = database;

  final RealtimeDatabaseService _database;

  DatabaseReference get _root => _database.instance.ref();

  static Map<Object?, Object?>? asObjectMap(Object? value) {
    if (value is Map) {
      return Map<Object?, Object?>.from(value);
    }
    return null;
  }

  static Map<String, Object?> stringKeyMap(Object? value) {
    final Map<Object?, Object?>? m = ChatRemoteDataSource.asObjectMap(value);
    if (m == null) {
      return <String, Object?>{};
    }
    return m.map((Object? k, Object? v) => MapEntry(k!.toString(), v));
  }

  Stream<List<ChatModel>> watchUserChats(String uid) =>
      _root.child('userChats/$uid').onValue.map((DatabaseEvent event) {
        final DataSnapshot snap = event.snapshot;
        if (!snap.exists) {
          return <ChatModel>[];
        }
        final List<ChatModel> rows = <ChatModel>[];
        for (final DataSnapshot child in snap.children) {
          final String? chatDocId = child.key;
          if (chatDocId == null || chatDocId.isEmpty) {
            continue;
          }
          final Map<String, Object?> raw = ChatRemoteDataSource.stringKeyMap(child.value);
          if (raw.isEmpty) {
            rows.add(ChatModel.fromUserChatsFallback(chatDocId: chatDocId, currentUid: uid));
          } else {
            rows.add(ChatModel.fromUserChatsSnapshot(chatDocId: chatDocId, raw: raw, currentUid: uid));
          }
        }
        rows.sort((ChatModel a, ChatModel b) => (b.createdAtMillis ?? 0).compareTo(a.createdAtMillis ?? 0));
        return rows;
      });

  Stream<List<MessageModel>> watchMessages({required String chatId, required int limit}) =>
      _root.child('messages/$chatId').orderByChild('createdAt').limitToLast(limit).onValue.map((DatabaseEvent event) {
        final DataSnapshot snap = event.snapshot;
        if (!snap.exists) {
          return <MessageModel>[];
        }
        final List<MessageModel> out = <MessageModel>[];
        for (final DataSnapshot child in snap.children) {
          final String? key = child.key;
          if (key == null) {
            continue;
          }
          final Object? val = child.value;
          final Map<Object?, Object?>? objMap = ChatRemoteDataSource.asObjectMap(val);
          if (objMap == null) {
            continue;
          }
          out.add(MessageModel.fromRtdb(key, objMap));
        }
        out.sort((MessageModel a, MessageModel b) => a.createdAtMillis.compareTo(b.createdAtMillis));
        return out;
      });

  Future<List<MessageModel>> loadOlderMessages({
    required String chatId,
    required int beforeCreatedAtMillis,
    required int limit,
  }) async {
    final DataSnapshot snap = await _root
        .child('messages/$chatId')
        .orderByChild('createdAt')
        .endBefore(beforeCreatedAtMillis)
        .limitToLast(limit)
        .get();
    if (!snap.exists) {
      return <MessageModel>[];
    }
    final List<MessageModel> out = <MessageModel>[];
    for (final DataSnapshot child in snap.children) {
      final String? key = child.key;
      if (key == null) {
        continue;
      }
      final Object? val = child.value;
      final Map<Object?, Object?>? objMap = ChatRemoteDataSource.asObjectMap(val);
      if (objMap == null) {
        continue;
      }
      out.add(MessageModel.fromRtdb(key, objMap));
    }
    out.sort((MessageModel a, MessageModel b) => a.createdAtMillis.compareTo(b.createdAtMillis));
    return out;
  }

  Future<void> sendMessage({
    required String senderId,
    required String receiverId,
    required String text,
    required String senderDisplayName,
    String? senderPhotoUrl,
    required String receiverDisplayName,
    String? receiverPhotoUrl,
  }) async {
    final String chatId = buildDeterministicChatId(senderId, receiverId);
    final DatabaseReference root = _root;
    final DataSnapshot chatSnap = await root.child('chats/$chatId').get();
    final bool newChat = !chatSnap.exists;
    final DatabaseReference pushRef = root.child('messages/$chatId').push();
    final String? messageKey = pushRef.key;
    if (messageKey == null || messageKey.isEmpty) {
      throw StateError('ChatRemoteDataSource.sendMessage: push key is null');
    }
    final int nowMillis = DateTime.now().millisecondsSinceEpoch;
    final Map<String, Object?> updates = <String, Object?>{
      'messages/$chatId/$messageKey': <String, Object?>{
        'messageId': messageKey,
        'senderId': senderId,
        'receiverId': receiverId,
        'text': text,
        'createdAt': nowMillis,
        'seen': false,
      },
      'userChats/$senderId/$chatId/chatId': chatId,
      'userChats/$senderId/$chatId/otherUid': receiverId,
      'userChats/$senderId/$chatId/otherDisplayName': receiverDisplayName,
      'userChats/$senderId/$chatId/lastMessage': text,
      'userChats/$senderId/$chatId/lastMessageSenderId': senderId,
      'userChats/$senderId/$chatId/lastMessageTimestamp': nowMillis,
      'userChats/$senderId/$chatId/unreadCount': 0,
      'userChats/$receiverId/$chatId/chatId': chatId,
      'userChats/$receiverId/$chatId/otherUid': senderId,
      'userChats/$receiverId/$chatId/otherDisplayName': senderDisplayName,
      'userChats/$receiverId/$chatId/lastMessage': text,
      'userChats/$receiverId/$chatId/lastMessageSenderId': senderId,
      'userChats/$receiverId/$chatId/lastMessageTimestamp': nowMillis,
      'userChats/$receiverId/$chatId/unreadCount': ServerValue.increment(1),
    };
    if (senderPhotoUrl != null && senderPhotoUrl.isNotEmpty) {
      updates['userChats/$receiverId/$chatId/otherPhotoUrl'] = senderPhotoUrl;
    }
    if (receiverPhotoUrl != null && receiverPhotoUrl.isNotEmpty) {
      updates['userChats/$senderId/$chatId/otherPhotoUrl'] = receiverPhotoUrl;
    }
    if (newChat) {
      updates['chats/$chatId/chatId'] = chatId;
      updates['chats/$chatId/createdAt'] = nowMillis;
      updates['chats/$chatId/participants/$senderId'] = true;
      updates['chats/$chatId/participants/$receiverId'] = true;
    }
    await root.update(updates);
  }

  Future<void> ensureChat({required String chatId, required String currentUid, required String otherUid}) async {
    final DatabaseReference chatRef = _root.child('chats/$chatId');
    final DataSnapshot snap = await chatRef.get();
    if (snap.exists) {
      return;
    }
    final int nowMillis = DateTime.now().millisecondsSinceEpoch;
    await chatRef.set(<String, Object?>{
      'chatId': chatId,
      'createdAt': nowMillis,
      'participants': <String, Object?>{currentUid: true, otherUid: true},
    });
  }

  Future<void> markMessagesSeen({required String chatId, required String currentUid}) async {
    const int maxMessagesToInspect = 200;
    final DataSnapshot snap = await _root.child('messages/$chatId').get();
    if (!snap.exists) {
      await _root.child('userChats/$currentUid/$chatId/unreadCount').set(0);
      return;
    }

    final List<DataSnapshot> rows = snap.children.toList();

    int createdAtMillis(DataSnapshot msg) {
      final Object? v = msg.child('createdAt').value;
      if (v is int) {
        return v;
      }
      if (v is num) {
        return v.round();
      }
      return 0;
    }

    rows.sort((DataSnapshot a, DataSnapshot b) => createdAtMillis(a).compareTo(createdAtMillis(b)));

    final int start = rows.length > maxMessagesToInspect ? rows.length - maxMessagesToInspect : 0;
    final Iterable<DataSnapshot> recent = rows.skip(start);

    final Map<String, Object?> updates = <String, Object?>{};
    for (final DataSnapshot child in recent) {
      final String? key = child.key;
      if (key == null) {
        continue;
      }
      final Object? val = child.value;
      final Map<Object?, Object?>? objMap = ChatRemoteDataSource.asObjectMap(val);
      if (objMap == null) {
        continue;
      }
      final MessageModel m = MessageModel.fromRtdb(key, objMap);
      if (m.receiverId == currentUid && !m.seen) {
        updates['messages/$chatId/$key/seen'] = true;
      }
    }
    if (updates.isEmpty) {
      await _root.child('userChats/$currentUid/$chatId/unreadCount').set(0);
      return;
    }
    updates['userChats/$currentUid/$chatId/unreadCount'] = 0;
    await _root.update(updates);
  }
}
