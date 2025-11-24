import 'package:equatable/equatable.dart';

class LeaderboardState extends Equatable {
  final bool loading;
  final List<Map<String, dynamic>> leaderboard;
  final int todaysTotal;
  final int? totalMalas;
  final int currentStreak;
  final int longestStreak;
  final String? error;

  const LeaderboardState({
    required this.loading,
    required this.leaderboard,
    required this.todaysTotal,
    required this.currentStreak,
    required this.longestStreak,
    required this.error,
    required this.totalMalas,
  });

  factory LeaderboardState.initial() => LeaderboardState(
        loading: false,
        leaderboard: const [],
        todaysTotal: 0,
        currentStreak: 0,
        longestStreak: 0,
        error: null,
        totalMalas: 0,
      );

  LeaderboardState copyWith({
    bool? loading,
    List<Map<String, dynamic>>? leaderboard,
    int? todaysTotal,
    int? totalMalas,
    int? currentStreak,
    int? longestStreak,
    String? error,
  }) {
    return LeaderboardState(
      loading: loading ?? this.loading,
      leaderboard: leaderboard ?? this.leaderboard,
      todaysTotal: todaysTotal ?? this.todaysTotal,
      totalMalas: totalMalas ?? this.totalMalas,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      error: error,
    );
  }

  @override
  List<Object?> get props =>
      [loading, leaderboard, todaysTotal, currentStreak, error];
}
