import 'package:flutter_bloc/flutter_bloc.dart';
import 'message_event.dart';
import 'message_state.dart';
import '../../data/message_repository.dart';

class MessageBloc extends Bloc<MessageEvent, MessageState> {
  final MessageRepository repository;

  MessageBloc(this.repository) : super(MessageInitial()) {
    on<AddMessageEvent>((event, emit) async {
      emit(MessageLoading());
      try {
        await repository.addMessage(event.content);
        emit(MessageSuccess());
      } catch (e) {
        emit(MessageFailure(e.toString()));
      }
    });
  }
}
