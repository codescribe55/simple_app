abstract class MessageState {}

class MessageInitial extends MessageState {}
class MessageLoading extends MessageState {}
class MessageSuccess extends MessageState {}
class MessageFailure extends MessageState {
  final String error;
  MessageFailure(this.error);
}
