enum LeaderboardType { topAgency, topHost, topUser }

enum TimeFilter { daily, weekly, monthly }

class UserModel {
  final int rank;
  final String name;
  final String avatar;
  final String coins;

  UserModel({
    required this.rank,
    required this.name,
    required this.avatar,
    required this.coins,
  });
}

