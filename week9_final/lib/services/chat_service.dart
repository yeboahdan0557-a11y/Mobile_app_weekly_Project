import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<QuerySnapshot<Map<String, dynamic>>> messagesStream(String chatId) {
    return _db
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots();
  }

  Future<void> sendTextMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    required String text,
  }) async {
    await _db.collection('chats').doc(chatId).collection('messages').add({
      'senderId': senderId,
      'senderName': senderName,
      'text': text,
      'timestamp': FieldValue.serverTimestamp(),
    });
    await _updateChatMetadata(
      chatId: chatId,
      senderId: senderId,
      lastMessage: text,
    );
  }

  Future<void> _updateChatMetadata({
    required String chatId,
    required String senderId,
    required String lastMessage,
  }) {
    return _db.collection('chats').doc(chatId).set({
      'participants': FieldValue.arrayUnion([senderId]),
      'lastMessage': lastMessage,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
