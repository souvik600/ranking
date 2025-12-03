import 'package:get/get.dart';

import '../../../core/utils/constants.dart';
import '../../../data/models/top_user_model.dart';
import '../../../data/models/user_model.dart';

class LeaderboardController extends GetxController {
  final selectedLeaderboard = LeaderboardType.topAgency.obs;
  final selectedTimeFilter = TimeFilter.daily.obs;
  final RxList<UserModel> users = <UserModel>[].obs;
  final RxList<TopUserModel> topUsers = <TopUserModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
    loadTopUsers();
  }

  void changeLeaderboardType(LeaderboardType type) {
    selectedLeaderboard.value = type;
    loadUsers();
    loadTopUsers();
  }

  void changeTimeFilter(TimeFilter filter) {
    selectedTimeFilter.value = filter;
    loadUsers();
    loadTopUsers();
  }

  void loadUsers() {
    users.value = _getDummyUsers();
  }

  void loadTopUsers() {
    topUsers.value = [
      TopUserModel(
        rank: 1,
        name: "𝚛𝚊𝚑𝚊𝚗𝚊 𝚔𝚊𝚖𝚊",
        avatar: AppAssets.avatar1,
        coins: "10k",
      ),
      TopUserModel(
        rank: 2,
        name: "𝔪𝔡 𝔯𝔞𝔥𝔪𝔞𝔫",
        avatar: AppAssets.avatar2,
        coins: "10k",
      ),
      TopUserModel(
        rank: 3,
        name: "❖❀～ ɴᴜꜱʀᴀᴛ ᴊᴀʜᴀɴ\n ～❀❖",
        avatar: AppAssets.avatar3,
        coins: "10k",
      ),
    ];
  }

  List<UserModel> _getDummyUsers() {
    return [
      UserModel(
        rank: 4,
        name: "💞🐚  ⓣ𝔞ⓃĮΔ𝓇ʲ𝔞  ♠🐤",
        avatar: AppAssets.avatar4,
        coins: "10k",
      ),
      UserModel(
        rank: 5,
        name: "ɳιʅαɳʝσɳα",
        avatar: AppAssets.avatar5,
        coins: "10k",
      ),
      UserModel(
        rank: 6,
        name: "k໐๓໐likค",
        avatar: AppAssets.avatar6,
        coins: "10k",
      ),
      UserModel(
        rank: 7,
        name: "k໐๓໐likค",
        avatar: AppAssets.avatar7,
        coins: "10k",
      ),
      UserModel(
        rank: 8,
        name: "k໐๓໐likค",
        avatar: AppAssets.avatar8,
        coins: "10k",
      ),
      UserModel(
        rank: 9,
        name: "Maria Khanom",
        avatar: AppAssets.avatar9,
        coins: "10k",
      ),
      UserModel(
        rank: 10,
        name: "k໐๓໐likค",
        avatar: AppAssets.avatar10,
        coins: "10k",
      ),
    ];
  }
}