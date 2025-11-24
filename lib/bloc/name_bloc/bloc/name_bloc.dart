import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/name_repository.dart';

part 'name_event.dart';
part 'name_state.dart';

class NameBloc extends Bloc<NameEvent, NameState> {
  final NameRepository repository;

  NameBloc({required this.repository}) : super(NameInitial()) {
    on<SubmitNameEvent>(_onSubmitName);
  }

  Future<void> _onSubmitName(
      SubmitNameEvent event, Emitter<NameState> emit) async {
    emit(NameLoading());
    try {
      final success = await repository.registerUserName(event.username);
      if (success) {
        emit(NameSuccess());
      } else {
        emit(const NameFailure("Failed to save name"));
      }
    } catch (e) {
      emit(NameFailure(e.toString()));
    }
  }
}
