//init//loading//loaded//error//
import 'package:bloc_eg/model/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class UserState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserInit extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  List<UserModel> userList;
  UserLoaded(this.userList);
  List<Object?> get props => [userList];
}

class UserError extends UserState {
  String error;
  UserError(this.error);
  List<Object?> get props => [error];
}
