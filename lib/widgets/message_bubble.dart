import 'package:chat_messaging_ui/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import '../models/message_model.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: message.isMe
              ? AppColors.primary
              : AppColors.primary.withOpacity(0.75),
          borderRadius: BorderRadius.circular(16),
        ),

        child: Text(
          message.text,
          style: TextStyle(
            color: message.isMe ? AppColors.white : AppColors.white,
          ),
        ),
      ),
    );
  }
}
