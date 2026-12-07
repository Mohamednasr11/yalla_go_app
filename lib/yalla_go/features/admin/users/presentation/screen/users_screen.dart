import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/'
    'DeleteUser/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/'
    'GetAllUsersBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/'
    'widgets/get_all_users_body.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<GetAllUsersBloc>()
            ..add(const GetAllUsersEvent.getAllUsers()),
        ),
        BlocProvider(
          create: (context) => sl<DeleteUsersBloc>(),
        ),
      ],
      child: const Scaffold(
        backgroundColor: Colors.transparent,
        body: GetAllUsersBody(),
      ),
    );
  }
}
