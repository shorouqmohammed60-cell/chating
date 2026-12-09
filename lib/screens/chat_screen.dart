
import 'dart:convert';

import 'package:chating/services/auth_service.dart';
import 'package:chating/services/message_service.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ImagePicker _picker = ImagePicker();

  final TextEditingController messageController =
      TextEditingController();

  final MessageService _messageService = MessageService();
  final AuthService _authService = AuthService();

  // Pick and send image
  Future<void> pickerImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 60,
        maxWidth: 1024,
        maxHeight: 1024,
      );

      if (image == null) return;

      // Convert image to bytes
      final imageBytes = await image.readAsBytes();

      // Check image size (700 KB)
      if (imageBytes.length > 700 * 1024) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Image is too large. Choose a smaller image.'),
          ),
        );
        return;
      }

      // Convert bytes to Base64
      final String image64 = base64Encode(imageBytes);

      // Get current user
      final User? user = FirebaseAuth.instance.currentUser;

      if (user == null) return;

      // Send image to Firestore
      await _messageService.sendImage(
        senderId: user.uid,
        image64: image64,
      );

    } catch (e) {
      debugPrint('Error sending image: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // Send text message
  Future<void> sendMessage() async {
    final String message = messageController.text.trim();

    if (message.isEmpty) return;

    final User? user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    try {
      await _messageService.sendMessage(
        senderId: user.uid,
        message: message,
      );

      messageController.clear();

    } catch (e) {
      debugPrint('Error sending message: $e');
    }
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId =
        FirebaseAuth.instance.currentUser?.uid;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            color: Colors.white,
            onPressed: () {
              Navigator.pushNamed(
                context,
                'welcome_screen',
              );
            },
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
          ),

          actions: [
            IconButton(
              onPressed: () async {
                await _authService.logout();

                if (!mounted) return;

                Navigator.pushNamedAndRemoveUntil(
                  context,
                  'welcome_screen',
                  (route) => false,
                );
              },
              icon: const Icon(
                Icons.logout,
                color: Colors.white,
              ),
            ),
          ],

          backgroundColor: Colors.orange,

          title: const Text(
            "Chat Screen",
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
            ),
          ),
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),

          child: Column(
            children: [

              // Messages list
              Expanded(
                child: StreamBuilder<
                    QuerySnapshot<Map<String, dynamic>>>(
                  stream: FirebaseFirestore.instance
                      .collection('messages')
                      .snapshots(),

                  builder: (context, snapshot) {

                    if (snapshot.hasError) {
                      return const Center(
                        child: Text('Something went wrong'),
                      );
                    }

                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    final messages =
                        snapshot.data?.docs.toList() ?? [];

                    // Sort messages by timestamp
                    final pendingTimestamp = Timestamp.now();

                    Timestamp? timestampForSort(
                      QueryDocumentSnapshot<
                          Map<String, dynamic>> message,
                    ) {
                      final timestamp =
                          message.data()['timestamp'];

                      if (timestamp is Timestamp) {
                        return timestamp;
                      }

                      return message.metadata.hasPendingWrites
                          ? pendingTimestamp
                          : null;
                    }

                    messages.sort((left, right) {
                      final leftTimestamp =
                          timestampForSort(left);

                      final rightTimestamp =
                          timestampForSort(right);

                      if (leftTimestamp == null &&
                          rightTimestamp == null) {
                        return left.id.compareTo(right.id);
                      }

                      if (leftTimestamp == null) return -1;

                      if (rightTimestamp == null) return 1;

                      return leftTimestamp.compareTo(
                        rightTimestamp,
                      );
                    });

                    return ListView.builder(
                      itemCount: messages.length,

                      itemBuilder: (context, index) {

                        final messageSnapshot =
                            messages[index];

                        final messageData =
                            messageSnapshot.data();

                        // Message type
                        final messageType =
                            messageData['type'] ?? 'text';

                        // Message text
                        final messageText =
                            messageData['message'] ?? '';

                        // Current user
                        final isCurrentUser =
                            messageData['senderId'] ==
                                currentUserId;

                        // Timestamp
                        final timestamp =
                            messageData['timestamp'];

                        DateTime? messageDate;

                        if (timestamp is Timestamp) {
                          messageDate = timestamp.toDate();
                        } else if (messageSnapshot
                            .metadata.hasPendingWrites) {
                          messageDate = DateTime.now();
                        }

                        final timeText = messageDate == null
                            ? ''
                            : MaterialLocalizations.of(context)
                                .formatTimeOfDay(
                                TimeOfDay.fromDateTime(
                                  messageDate,
                                ),
                              );

                        return Align(
                          alignment: isCurrentUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,

                          child: Container(
                            constraints: BoxConstraints(
                              maxWidth:
                                  MediaQuery.of(context).size.width *
                                      0.75,
                            ),

                            margin: const EdgeInsets.symmetric(
                              vertical: 5,
                            ),

                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),

                            decoration: BoxDecoration(
                              color: isCurrentUser
                                  ? Colors.orange
                                  : Colors.grey.shade200,

                              borderRadius: BorderRadius.only(
                                topLeft:
                                    const Radius.circular(16),
                                topRight:
                                    const Radius.circular(16),

                                bottomLeft: Radius.circular(
                                  isCurrentUser ? 16 : 4,
                                ),

                                bottomRight: Radius.circular(
                                  isCurrentUser ? 4 : 16,
                                ),
                              ),
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              mainAxisSize: MainAxisSize.min,

                              children: [

                                // Show image or text
                                if (messageType == 'image')
                                  ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(12),

                                    child: Image.memory(
                                      base64Decode(
                                        messageData['image64'],
                                      ),

                                      width: 200,
                                      fit: BoxFit.cover,

                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return const Text(
                                          'Unable to display image',
                                        );
                                      },
                                    ),
                                  )
                                else
                                  Text(
                                    messageText.toString(),

                                    style: TextStyle(
                                      color: isCurrentUser
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),

                                // Show message time
                                if (timeText.isNotEmpty) ...[
                                  const SizedBox(height: 4),

                                  Text(
                                    timeText,

                                    style: TextStyle(
                                      fontSize: 11,

                                      color: isCurrentUser
                                          ? Colors.white70
                                          : Colors.black54,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // Message input
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [

                  // Gallery button
                  IconButton(
                    onPressed: pickerImage,

                    icon: const Icon(Icons.image),

                    color: Colors.orange,
                  ),

                  // Text field
                  Expanded(
                    child: TextFormField(
                      controller: messageController,

                      autocorrect: true,

                      keyboardType: TextInputType.text,

                      decoration: InputDecoration(
                        hintText: "Enter your message...",

                        filled: true,

                        fillColor:
                            const Color.fromARGB(
                          255,
                          214,
                          211,
                          211,
                        ),

                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),

                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // Send button
                  Container(
                    height: 50,
                    width: 50,

                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      shape: BoxShape.circle,
                    ),

                    child: IconButton(
                      onPressed: sendMessage,

                      icon: const Icon(
                        Icons.send_rounded,
                      ),

                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
