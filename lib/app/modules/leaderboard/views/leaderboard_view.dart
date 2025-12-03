import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/leaderboard_controller.dart';
import '../widgets/header_section.dart';
import '../widgets/tab_selector.dart';
import '../widgets/top_users_section.dart';
import '../widgets/user_list_item.dart';

class LeaderboardView extends GetView<LeaderboardController> {
  const LeaderboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF7D2828), Color(0xFF4A1515)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 6),
              const HeaderSection(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      const TimeFilterTabs(),
                      TopUsersSection(),
                      const SizedBox(height: 10),
                      Obx(
                        () => Column(
                          children: controller.users
                              .map((user) => UserListItem(user: user))
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
