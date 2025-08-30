import 'package:e_commerce_app/data/remote/repository/user_repo.dart';
import 'package:e_commerce_app/utils/constants/app_constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepo;

  UserBloc({required this.userRepo}) : super(UserInitialState()) {
    on<UserRegisterEvent>(_onUserRegister);
    on<UserLoginEvent>(_onUserLogin);
  }

  void _onUserRegister(UserRegisterEvent event, Emitter<UserState> emit) async {
    emit(UserLoadingState());
    try {
      dynamic mData = await userRepo.signUpUser(
          name: event.name,
          mobileNo: event.mobileNo,
          email: event.email,
          pass: event.pass);

      if (mData["status"]) {
        ///store user token
        SharedPreferences prefs =
            await SharedPreferences.getInstance();
        prefs.setString(AppConstants.prefUserToken, mData['token'] ??"");
        emit(UserSuccessState());
      } else {
        emit(UserFailureState(
            errorMessage: mData['message'] ?? "Registration failed"));
      }
    } catch (e) {
      emit(UserFailureState(errorMessage: e.toString()));
    }
  }

  void _onUserLogin(UserLoginEvent event, Emitter<UserState> emit) async {
    emit(UserLoadingState());
    try {
      dynamic mData =
          await userRepo.loginUser(email: event.email, pass: event.pass);

      if (mData["status"]) {
        emit(UserSuccessState());
      } else {
        emit(
            UserFailureState(errorMessage: mData["message"] ?? "Login failed"));
      }
    } catch (e) {
      emit(UserFailureState(errorMessage: e.toString()));
    }
  }
}
