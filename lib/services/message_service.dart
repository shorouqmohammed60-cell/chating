import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';


class MessageService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> sendMessage({
    required String senderId,
    required String message,
    
  }) async {
    await _firestore.collection('messages').add({
      'senderId': senderId,
      'message': message,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }


Future<void> sendImage({
  required String senderId,
  required String image64,
}) async {
  await _firestore.collection('messages').add({
    'senderId': senderId,
    'image64': image64,
    'type': 'image',
    'timestamp': FieldValue.serverTimestamp(),
  });
}

  
}
