import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'states.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialStateStates());

  static LoginCubit get(context) => BlocProvider.of(context);

  FirebaseAuth auth = FirebaseAuth.instance;

  void userLogin({required String email, required String password}) async {
    emit(LoginLoadingState());

    try {
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // نرسل مباشرة الـ User
      User user = userCredential.user!;

      emit(LoginSuccessState(user, 200));
    } on FirebaseAuthException catch (e) {
      emit(LoginErrorState(e.message ?? "Login failed"));
    } catch (e) {
      emit(LoginErrorState(e.toString()));
    }
  }

  void logout() async {
    await auth.signOut();
    emit(LoginInitialStateStates());
  }
}
