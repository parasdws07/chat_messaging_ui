import 'package:chat_messaging_ui/screens/home/chats/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/chat_model.dart';
import '../core/constants/app_colors.dart';

class ChatTile extends StatelessWidget {
  final ChatModel chat;

  const ChatTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    final bool isTyping = chat.message.contains("typing");

    return InkWell(
      onTap: () {
        Get.to(() => ChatScreen(chat: chat));
      },

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

        child: Row(
          children: [
            CircleAvatar(radius: 26, backgroundImage: NetworkImage(chat.image)),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),

                      Text(
                        chat.time,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    chat.message,
                    style: TextStyle(
                      fontSize: 13,
                      color: isTyping ? AppColors.primary : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),

            if (chat.unread > 0)
              Container(
                height: 22,
                width: 22,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  chat.unread.toString(),
                  style: const TextStyle(color: AppColors.white, fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
