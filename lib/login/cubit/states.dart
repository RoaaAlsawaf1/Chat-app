import 'package:firebase_auth/firebase_auth.dart';

abstract class LoginStates {}

class LoginInitialStateStates extends LoginStates {}
class LoginLoadingState extends LoginStates {}
class LoginSuccessState extends LoginStates {
  final User user;
  final int statusCode;

  LoginSuccessState(this.user, this.statusCode);
}
class LoginErrorState extends LoginStates {
  final String error;

  LoginErrorState(this.error);
}
