import 'package:equatable/equatable.dart';

abstract class ChantingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ChantingInitial extends ChantingState {}

class ChantingLoading extends ChantingState {}        
class ChantSummaryLoading extends ChantingState {}     
class LeaderboardLoading extends ChantingState {}        


/// 🔵 After adding chanting entry (entry + streaks)
class ChantingSuccess extends ChantingState {
  final Map<String, dynamic> result;
  ChantingSuccess(this.result);

  @override
  List<Object?> get props => [result];
}

/// 🔵 Summary Loaded (total rounds, daily data, streaks)
class ChantSummaryLoaded extends ChantingState {
  final Map<String, dynamic> summary;
  ChantSummaryLoaded(this.summary);

  @override
  List<Object?> get props => [summary];
}

/// 🔵 Leaderboard Loaded
class LeaderboardLoaded extends ChantingState {
  final List<dynamic> leaderboard;
  LeaderboardLoaded(this.leaderboard);

  @override
  List<Object?> get props => [leaderboard];
}

class ChantingError extends ChantingState {
  final String message;
  ChantingError(this.message);

  @override
  List<Object?> get props => [message];
}
