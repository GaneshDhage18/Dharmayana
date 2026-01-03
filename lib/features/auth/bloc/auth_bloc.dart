import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  String? selectedState;

  AuthBloc() : super(AuthInitial()) {
    on<SelectStateEvent>(_onSelectState);
  }

  void _onSelectState(SelectStateEvent event, emit) {
    selectedState = event.stateName;
    emit(StateSelectedState(selectedState: event.stateName));
  }
}
