import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/user_model.dart';
import '../controllers/leaderboard_controller.dart';

class LeaderboardTypeSelector extends GetView<LeaderboardController> {
  const LeaderboardTypeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.darkBrown,
        border: Border.all(color: AppColors.borderBlue, width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: Obx(
            () => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildTab('Top Agency', LeaderboardType.topAgency),
            const SizedBox(width: 3),
            _buildTab('Top Host', LeaderboardType.topHost),
            const SizedBox(width: 3),
            _buildTab('Top user', LeaderboardType.topUser),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String title, LeaderboardType type) {
    final isSelected = controller.selectedLeaderboard.value == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.changeLeaderboardType(type),
        child: Container(
          height: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF2D2D2D) : Colors.transparent,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

// Time Filter Tabs
class TimeFilterTabs extends GetView<LeaderboardController> {
  const TimeFilterTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Obx(
            () => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildTimeTab('Daily', TimeFilter.daily),
            const SizedBox(width: 12),
            _buildTimeTab('Weekly', TimeFilter.weekly),
            const SizedBox(width: 12),
            _buildTimeTab('Monthly', TimeFilter.monthly),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeTab(String title, TimeFilter filter) {
    final isSelected = controller.selectedTimeFilter.value == filter;

    return GestureDetector(
      onTap: () => controller.changeTimeFilter(filter),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.red : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}