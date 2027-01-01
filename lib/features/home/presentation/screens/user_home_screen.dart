import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/get_it.dart';

import '../../../exercises/presentation/cubit/sections_cubit.dart';
import '../widgets/user_home_screen_body.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.get<SectionsCubit>()..loadSections(),
      child: const UserHomeScreenBody(),
    );
  }
}
