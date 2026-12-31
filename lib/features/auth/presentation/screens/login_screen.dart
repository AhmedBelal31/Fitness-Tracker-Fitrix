import 'package:fitrix/core/di/get_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/login/login_cubit.dart';
import '../widgets/login_widgets/login_listener.dart';
import '../widgets/login_widgets/login_screen_body.dart';

//
//
//             String route;
//               route = Routes.userHostScreen;
//               route = Routes.trainerHostScreen;
//               route = Routes.userHostScreen;
//
//
//               context.pushReplacementNamed(route);
//
//             ScaffoldMessenger.of(context).showSnackBar(
//
//             await Future.delayed(const Duration(milliseconds: 500));
//
//               context.pushReplacementNamed(Routes.completeProfileScreen);
//             ScaffoldMessenger.of(context).showSnackBar(
//                         state.errorMessage!,
//                     ScaffoldMessenger.of(context).hideCurrentSnackBar();

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.get<LoginCubit>()..initialize(),
      child: BlocListener<LoginCubit, LoginState>(
        listener: LoginListener.handleStateChange,
        child: const LoginScreenBody(),
      ),
    );
  }
}
