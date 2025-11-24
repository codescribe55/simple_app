import 'package:flutter_bloc/flutter_bloc.dart';
import 'leaderboard_event.dart';
import 'leaderboard_state.dart';
import '../../data/leaderboard_repository.dart';
import 'package:intl/intl.dart';

class LeaderboardBloc extends Bloc<LeaderboardEvent, LeaderboardState> {
  final LeaderboardRepository repository;

  LeaderboardBloc(LeaderboardRepository leaderboardRepository, {required this.repository})
      : super(LeaderboardState.initial()) {
    on<FetchLeaderboardAndSummaryEvent>(_onFetchLeaderboardAndSummary);
  }

  Future<void> _onFetchLeaderboardAndSummary(
      FetchLeaderboardAndSummaryEvent event,
      Emitter<LeaderboardState> emit) async {

    try {
      emit(state.copyWith(loading: true, error: null));

      // FETCH LEADERBOARD
      final leaderboard = await repository.fetchLeaderboardData();

      // FETCH SUMMARY
      final summary = await repository.fetchSummary();

       final int totalGlobalMalas = leaderboard.fold<int>(
        0,
        (sum, user) =>
            sum + (int.tryParse(user['total_rounds'].toString()) ?? 0),
      );

      // ------------------------------
      // Extract today's total
      // ------------------------------
      int todaysTotal = 0;
      final todayStr = DateFormat("yyyy-MM-dd").format(DateTime.now());

      for (final entry in summary['daily']) {
        final dbDate = DateFormat("yyyy-MM-dd")
    .format(DateTime.parse(entry['date'].toString()));

if (dbDate == todayStr) {
  todaysTotal = int.tryParse(entry['rounds'].toString()) ?? 0;
  break;
}
      }

      // ------------------------------
      // Extract streak
      // ------------------------------
      final streak = summary['streaks'] ?? {};
      int currentStreak =
          int.tryParse(streak['current_streak'].toString()) ?? 0;
      int longestStreak =
          int.tryParse(streak['longest_streak'].toString()) ?? 0;

      emit(state.copyWith(
        loading: false,
        leaderboard: leaderboard,
        todaysTotal: todaysTotal,
        currentStreak: currentStreak,
        longestStreak: longestStreak,
        totalMalas: totalGlobalMalas,
      ));
    } catch (e) {
      emit(state.copyWith(
        loading: false,
        error: e.toString(),
      ));
    }
  }
}
