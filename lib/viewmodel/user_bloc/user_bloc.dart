import 'package:bloc_eg/model/user_model.dart';
import 'package:bloc_eg/responsitory/api_service.dart';
import 'package:bloc_eg/viewmodel/user_bloc/user_event.dart';
import 'package:bloc_eg/viewmodel/user_bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  ApiService apiService = ApiService();
  UserBloc(this.apiService) : super(UserInit()) {
    on((event, state) async {
      emit(UserLoading());
      try {
        List<UserModel> userList = await apiService.fetchUserList();
        emit(UserLoaded(userList));
      } catch (e) {
        emit(UserError(e.toString()));
      }
    });
  }
}
