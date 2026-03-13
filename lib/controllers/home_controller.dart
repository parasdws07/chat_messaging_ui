import 'package:get/get.dart';
import '../models/chat_model.dart';
import '../core/constants/chat_data.dart';

class HomeController extends GetxController {
  List<ChatModel> chats = [];
  List<ChatModel> groups = [];
  List<ChatModel> contacts = [];

  int selectedTab = 0;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    chats = ChatData.chats;
    groups = ChatData.groups;
    contacts = ChatData.contacts;

    update();
  }

  void changeTab(int index) {
    selectedTab = index;
    update();
  }
}
