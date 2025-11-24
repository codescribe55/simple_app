import 'package:equatable/equatable.dart';

abstract class LeaderboardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchLeaderboardAndSummaryEvent extends LeaderboardEvent {}
