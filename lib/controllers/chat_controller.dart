import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/message_model.dart';

class ChatController extends GetxController {
  List<MessageModel> messages = [];

  final TextEditingController messageController = TextEditingController();

  @override
  void onInit() {
    super.onInit();

    messages = [
      MessageModel(text: "Hey 👋", isMe: false),
      MessageModel(
        text: "Are you available for a new UI project?",
        isMe: false,
      ),
      MessageModel(text: "Hello!", isMe: true),
      MessageModel(text: "Yes, I have space for the new task", isMe: true),
      MessageModel(text: "Cool, should I share the details now?", isMe: false),
    ];

    update();
  }

  void sendMessage() {
    final text = messageController.text.trim();

    if (text.isEmpty) return;

    messages.add(MessageModel(text: text, isMe: true));

    messageController.clear();

    update();
  }
}
