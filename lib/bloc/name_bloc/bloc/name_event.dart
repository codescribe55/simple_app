part of 'name_bloc.dart';

abstract class NameEvent extends Equatable {
  const NameEvent();

  @override
  List<Object?> get props => [];
}

class SubmitNameEvent extends NameEvent {
  final String username;

  const SubmitNameEvent(this.username);

  @override
  List<Object?> get props => [username];
}
