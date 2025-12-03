import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ranking/app/modules/leaderboard/widgets/tab_selector.dart';
import '../../../core/utils/constants.dart';
import '../controllers/leaderboard_controller.dart';

class HeaderSection extends GetView<LeaderboardController> {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(6, 0, 0, 0),
      width: double.infinity,
      height: 80,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.headerBg),
          fit: BoxFit.cover,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            onTap: () => Get.back(),
            child: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 28,
            ),
          ),
          const Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child:  LeaderboardTypeSelector(),
            ),
          ),
        ],
      ),
    );
  }
}

