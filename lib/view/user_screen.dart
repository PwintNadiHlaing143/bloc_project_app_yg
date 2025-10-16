import 'package:bloc_eg/responsitory/api_service.dart';
import 'package:bloc_eg/viewmodel/user_bloc/user_bloc.dart';
import 'package:bloc_eg/viewmodel/user_bloc/user_event.dart';
import 'package:bloc_eg/viewmodel/user_bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserScreen extends StatelessWidget {
  final ApiService apiService = ApiService();
  UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserBloc(apiService)..add(LoadEvent()),
      child: const UserScreenList(),
    );
  }
}

class UserScreenList extends StatelessWidget {
  const UserScreenList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserBloc, UserState>(
      builder: (context, state) {
        if (state is UserLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is UserLoaded) {
          final users = state.userList;
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text(user.firstName![0])),
                  title: Text(user.email!),
                  subtitle: Text(user.phone!),
                ),
              );
            },
          );
        } else if (state is UserError) {
          return Center(child: Text('Error: ${state.error}'));
        }
        return const Center(child: Text('No User Event'));
      },
    );
  }
}
