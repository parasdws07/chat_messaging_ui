import 'package:chat_messaging_ui/controllers/home_controller.dart';
import 'package:chat_messaging_ui/core/constants/app_colors.dart';
import 'package:chat_messaging_ui/core/constants/text_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatTabs extends StatelessWidget {
  const ChatTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (controller) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Container(
            height: 45,

            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(30),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                _tabItem(controller, 0, TextConstants.allChats),

                _tabItem(controller, 1, TextConstants.groups),

                _tabItem(controller, 2, TextConstants.contacts),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _tabItem(HomeController controller, int index, String title) {
    bool isSelected = controller.selectedTab == index;

    return GestureDetector(
      onTap: () => controller.changeTab(index),

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),

        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,

          borderRadius: BorderRadius.circular(25),
        ),

        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? AppColors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
