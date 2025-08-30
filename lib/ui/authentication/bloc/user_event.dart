part of 'user_bloc.dart';

sealed class UserEvent {}

class UserRegisterEvent extends UserEvent {
  final String name, email,mobileNo, pass;

  UserRegisterEvent({
    required this.name,
    required this.email,
    required this.mobileNo,
    required this.pass,
  });
}

class UserLoginEvent extends UserEvent {
  final String email, pass;

  UserLoginEvent({
    required this.email,
    required this.pass,
  });
}
