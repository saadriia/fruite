import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruithub/core/services/Git_it_services.dart';
import 'package:fruithub/features/auth/presentation/cubits/signin_cubit/signin_cubit.dart';
import 'package:fruithub/features/auth/presentation/views/signinBlocConsumer.dart';

import '../../domain/auth_repo.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});
  static const String routeName = 'LoginView';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SigninCubit(getIt.get<AuthRepo>()),
      child: Scaffold(body: signInViewBodyBlocConsumer()),
    );
  }
}
