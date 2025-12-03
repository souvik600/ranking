import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/constants.dart';
import '../../../data/models/top_user_model.dart';
import '../controllers/leaderboard_controller.dart';

class TopUsersSection extends GetView<LeaderboardController> {
  const TopUsersSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final list = controller.topUsers;
      final center = list.isNotEmpty
          ? list[0]
          : TopUserModel(rank: 1, name: "—", avatar: "", coins: "0");
      final left = list.length > 1
          ? list[1]
          : TopUserModel(rank: 2, name: "—", avatar: "", coins: "0");
      final right = list.length > 2
          ? list[2]
          : TopUserModel(rank: 3, name: "—", avatar: "", coins: "0");

      return Container(
        height: 340,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Podium background
            Positioned(
              bottom: 6,
              child: Image.asset(
                AppAssets.podiumBackground,
                width: 393,
                height: 122,
                fit: BoxFit.contain,
                errorBuilder: (c, e, st) {
                  return Container(
                    width: 300,
                    height: 120,
                    color: Colors.black12,
                  );
                },
              ),
            ),

            // Left (2nd place)
            Positioned(
              left: -7,
              top: 40,
              child: Column(
                children: [
                  _avatarWithFrame(
                    imagePath: left.avatar,
                    framePath: AppAssets.top2Frame,
                    size: 124,
                  ),
                  Text(
                    left.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  _coinsRow(left.coins),
                ],
              ),
            ),

            // Right (3rd place)
            Positioned(
              right: -7,
              top: 40,
              child: Column(
                children: [
                  _avatarWithFrame(
                    imagePath: right.avatar,
                    framePath: AppAssets.top3Frame,
                    size: 124,
                  ),
                  Text(
                    right.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  _coinsRow(right.coins),
                ],
              ),
            ),

            // Center (1st place) with crown and frame
            Positioned(
              top: -10,
              child: Column(
                children: [
                  _avatarWithFrame(
                    imagePath: center.avatar,
                    framePath: AppAssets.top1Frame,
                    size: 138,
                    avatarPadding: const EdgeInsets.only(
                      top: 32.0,
                      left: 32.0,
                      right: 32.0,
                      bottom: 16.0,
                    ),
                  ),
                  Text(
                    center.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  _coinsRow(center.coins),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _coinsRow(String coins) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          AppAssets.coinIcon,
          width: 14,
          height: 14,
          errorBuilder: (c, e, st) {
            return const Icon(
              Icons.monetization_on,
              size: 14,
              color: Color(0xFFFFD700),
            );
          },
        ),
        const SizedBox(width: 4),
        Text(
          coins,
          style: const TextStyle(
            color: Color(0xFFFFD700),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _avatarWithFrame({
    required String imagePath,
    required String framePath,
    required double size,
    EdgeInsets avatarPadding = const EdgeInsets.all(20.0),
  }) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Padding(
              padding: avatarPadding,
              child: ClipOval(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, st) {
                    return Container(
                      color: Colors.grey,
                      child: Icon(
                        Icons.person,
                        color: Colors.white,
                        size: size * 0.3,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Image.asset(
              framePath,
              fit: BoxFit.fill,
              errorBuilder: (c, e, st) {
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}