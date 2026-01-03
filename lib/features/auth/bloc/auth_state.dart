part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();
  
  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {}


final class StateSelectorInitial extends AuthState {}

class StateSelectedState extends AuthState {
  final String selectedState;
  final DateTime _time = DateTime.now();

  StateSelectedState({required this.selectedState});

  @override
  // TODO: implement props
  List<Object> get props => [selectedState,_time];
}