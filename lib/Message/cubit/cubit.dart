import 'package:bloc/bloc.dart';
import 'package:chat/Message/cubit/states.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../messageModel.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());
  static ChatCubit get(context) => BlocProvider.of(context);

  final CollectionReference messagesRef =
  FirebaseFirestore.instance.collection('messages');

  // إرسال رسالة إلى Firestore
  void sendMessage(String text) {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      final data = {
        'text': text,
        'sender': user.email ?? 'Unknown',
        'timestamp': FieldValue.serverTimestamp(),
      };
      messagesRef.add(data).then((docRef) {
        print("Message sent with ID: ${docRef.id}");
      }).catchError((error) {
        print("Failed to send message: $error");
      });
    } else {
      print("User is null, cannot send message");
    }
  }


  // استماع للرسائل مباشرة من Firestore
  Stream<List<Message>> getMessages() {
    return messagesRef
        .orderBy('timestamp', descending: false) // الأقدم أولاً
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        // ⚠️ أحيانًا serverTimestamp بتكون null لحظة إضافتها، خليك جاهز:
        final timestamp = data['timestamp'] != null
            ? (data['timestamp'] as Timestamp).toDate()
            : DateTime.now();

        return Message(
          text: data['text'],
          sender: data['sender'],
          timestamp: timestamp,
        );
      }).toList();
    });
  }


}
