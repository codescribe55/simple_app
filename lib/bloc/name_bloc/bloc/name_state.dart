part of 'name_bloc.dart';

abstract class NameState extends Equatable {
  const NameState();

  @override
  List<Object?> get props => [];
}

class NameInitial extends NameState {}

class NameLoading extends NameState {}

class NameSuccess extends NameState {}

class NameFailure extends NameState {
  final String error;
  const NameFailure(this.error);

  @override
  List<Object?> get props => [error];
}
