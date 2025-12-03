import 'package:get/get.dart';
import 'package:ranking/app/routes/app_routes.dart';

import '../modules/leaderboard/controllers/leaderboard_controller.dart';
import '../modules/leaderboard/views/leaderboard_view.dart';

class AppPages {
  static const INITIAL = Routes.LEADERBOARD;

  static final routes = [
    GetPage(
      name: Routes.LEADERBOARD,
      page: () => const LeaderboardView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LeaderboardController>(() => LeaderboardController());
      }),
    ),
  ];
}