part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class SelectStateEvent extends AuthEvent {
  final String stateName;

  const SelectStateEvent({required this.stateName});

  @override
  List<Object> get props => [stateName];
}