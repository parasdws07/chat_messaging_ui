import 'package:chat_messaging_ui/core/constants/text_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/chat_tile.dart';
import '../../widgets/chat_tabs.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        TextConstants.hello,
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        TextConstants.userName,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.white,
                        radius: 20,

                        child: Icon(Icons.search, color: AppColors.textPrimary),
                      ),

                      const SizedBox(width: 10),

                      CircleAvatar(
                        backgroundColor: AppColors.white,
                        radius: 20,

                        child: Icon(
                          Icons.more_vert,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            const ChatTabs(),

            const SizedBox(height: 10),

            Expanded(
              child: GetBuilder<HomeController>(
                builder: (controller) {
                  List list;

                  if (controller.selectedTab == 1) {
                    list = controller.groups;
                  } else if (controller.selectedTab == 2) {
                    list = controller.contacts;
                  } else {
                    list = controller.chats;
                  }

                  return ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      return ChatTile(chat: list[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: AppColors.primary,
      //   onPressed: () {},
      //   child: const Icon(Icons.place_sharp),
      // ),
    );
  }
}
