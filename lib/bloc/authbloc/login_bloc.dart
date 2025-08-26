import 'package:creative_flutter_app/bloc/authbloc/login_events.dart';
import 'package:creative_flutter_app/bloc/authbloc/login_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvents, LoginStates> {
  bool passwordVisibility = false;

  LoginBloc() : super(LoginIntial()) {
    on<ChangePasswordVisibilityEvents>((event, emit) {
      passwordVisibility = !passwordVisibility;
      emit(ChangePasswordVisibilityStates());
    });
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

}
