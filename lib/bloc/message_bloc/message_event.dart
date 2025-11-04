abstract class MessageEvent {}

class AddMessageEvent extends MessageEvent {
  final String content;
  AddMessageEvent(this.content);
}
