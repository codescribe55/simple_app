import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple/bloc/chanting_bloc/bloc/chanting_event.dart';
import 'package:simple/bloc/chanting_bloc/bloc/chanting_state.dart';
import 'package:simple/data/chanting_repository.dart';

class ChantingBloc extends Bloc<ChantingEvent, ChantingState> {
  final ChantingRepository repository;

  ChantingBloc(this.repository) : super(ChantingInitial()) {
    on<SubmitChantingEvent>(_onSubmitChanting);
    on<FetchChantSummaryEvent>(_onFetchSummary);
    on<FetchLeaderboardEvent>(_onFetchLeaderboard);
  }

  /* --------------------------------------------------------------------------
    🔵 ADD CHANT ENTRY
  -------------------------------------------------------------------------- */
  Future<void> _onSubmitChanting(
      SubmitChantingEvent event, Emitter<ChantingState> emit) async {
    try {
      emit(ChantingLoading());

      final result = await repository.addChant(
        rounds: event.rounds,
        chantDate: event.date,
      );

      emit(ChantingSuccess(result));
    } catch (e) {
      emit(ChantingError(e.toString()));
    }
  }

  /* --------------------------------------------------------------------------
    📊 GET SUMMARY
  -------------------------------------------------------------------------- */
  Future<void> _onFetchSummary(
      FetchChantSummaryEvent event, Emitter<ChantingState> emit) async {
    try {
      emit(ChantSummaryLoading());

      final summary = await repository.getSummary();

      emit(ChantSummaryLoaded(summary));
    } catch (e) {
      emit(ChantingError(e.toString()));
    }
  }

  /* --------------------------------------------------------------------------
    🏆 GET LEADERBOARD
  -------------------------------------------------------------------------- */
  Future<void> _onFetchLeaderboard(
      FetchLeaderboardEvent event, Emitter<ChantingState> emit) async {
    try {
      emit(LeaderboardLoading());

      final leaderboard = await repository.getLeaderboard();

      emit(LeaderboardLoaded(leaderboard));
    } catch (e) {
      emit(ChantingError(e.toString()));
    }
  }
}
