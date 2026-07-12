import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruithub/core/services/Git_it_services.dart';
import 'package:fruithub/features/auth/domain/auth_repo.dart';
import 'package:fruithub/features/auth/presentation/cubits/signup_cubit/signup_cubit.dart';
import 'package:fruithub/features/auth/presentation/views/SignupView_body.dart';
//import 'package:fruithub/features/auth/presentation/bloc/subject_bloc.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  static const String routeName = 'Signupview';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(getIt<AuthRepo>()),
      child: Scaffold(
        appBar: AppBar(title: const Text('انشاء حساب جديد')),
        body: const Center(child: SignupviewBody()),
      ),
    );
  }
}
