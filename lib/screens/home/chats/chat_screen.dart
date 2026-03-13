import 'package:chat_messaging_ui/controllers/chat_controller.dart';
import 'package:chat_messaging_ui/core/constants/app_colors.dart';
import 'package:chat_messaging_ui/core/constants/text_constants.dart';
import 'package:chat_messaging_ui/models/chat_model.dart';
import 'package:chat_messaging_ui/widgets/message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatScreen extends StatelessWidget {
  final ChatModel chat;

  ChatScreen({super.key, required this.chat});

  final ChatController controller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: Column(
          children: [
            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(chat.image),
                  ),

                  const SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        chat.name,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const Text(
                        TextConstants.online,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  const CircleAvatar(
                    backgroundColor: AppColors.lightGrey,
                    child: Icon(Icons.videocam, color: AppColors.textPrimary),
                  ),

                  const SizedBox(width: 10),

                  const CircleAvatar(
                    backgroundColor: AppColors.lightGrey,
                    child: Icon(Icons.call, color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            const Divider(),

            /// Messages
            Expanded(
              child: GetBuilder<ChatController>(
                builder: (controller) {
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.messages.length,
                    itemBuilder: (context, index) {
                      final message = controller.messages[index];

                      return MessageBubble(message: message);
                    },
                  );
                },
              ),
            ),

            /// Input Field
            Container(
              padding: const EdgeInsets.all(12),

              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),

                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: TextField(
                        controller: controller.messageController,

                        decoration: const InputDecoration(
                          hintText: TextConstants.typeMessage,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primary,

                    child: IconButton(
                      onPressed: controller.sendMessage,
                      icon: const Icon(Icons.send, color: AppColors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
