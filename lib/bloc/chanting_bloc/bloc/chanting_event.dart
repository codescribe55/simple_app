import 'package:equatable/equatable.dart';

abstract class ChantingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}


class SubmitChantingEvent extends ChantingEvent {
  final int rounds;
  final DateTime date;

  SubmitChantingEvent({required this.rounds, required this.date});

  @override
  List<Object?> get props => [rounds, date];
}
class FetchChantSummaryEvent extends ChantingEvent {}
class FetchLeaderboardEvent extends ChantingEvent {}
