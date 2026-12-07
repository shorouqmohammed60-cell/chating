 import 'package:cloud_firestore/cloud_firestore.dart';

class MessageService{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future <void> sendMessage({
    required String senderId,
    required String message,
  }) async {
    await _firestore.collection('messages').add({
      'senderId': senderId,
      'message': message,
      
    });
  }

}