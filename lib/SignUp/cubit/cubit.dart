
import 'package:bloc/bloc.dart';
import 'package:chat/login/cubit/states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/LoginModel.dart';
import '../../shared/network/remote/dio_helper.dart';

class LoginChefCubit extends Cubit<LoginStates> {
  LoginChefCubit() : super(LoginInitialStateStates());

  static LoginChefCubit get(context) => BlocProvider.of(context);

}