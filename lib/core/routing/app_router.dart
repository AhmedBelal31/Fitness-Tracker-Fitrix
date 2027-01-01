import 'package:fitrix/core/routing/page_transitions.dart';
import 'package:fitrix/features/auth/presentation/screens/complete_profile_screen.dart';
import 'package:fitrix/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:fitrix/features/auth/presentation/screens/login_screen.dart';
import 'package:fitrix/features/auth/presentation/screens/register_screen.dart';
import 'package:fitrix/features/chat/presentation/screens/chat_screen.dart';
import 'package:fitrix/features/chat/presentation/screens/conversations_screen.dart';
import 'package:fitrix/features/exercises/data/models/exercise_model.dart';
import 'package:fitrix/features/exercises/presentation/cubit/custom_exercises_cubit.dart';
import 'package:fitrix/features/exercises/presentation/cubit/exercises_cubit.dart';
import 'package:fitrix/features/exercises/presentation/cubit/sections_cubit.dart';
import 'package:fitrix/features/exercises/presentation/screens/create_custom_exercise_screen.dart';
import 'package:fitrix/features/exercises/presentation/screens/custom_exercises_screen.dart';
import 'package:fitrix/features/exercises/presentation/screens/exercise_details_screen.dart';
import 'package:fitrix/features/exercises/presentation/screens/exercise_progress_screen.dart';
import 'package:fitrix/features/exercises/presentation/screens/section_exercises_screen.dart';
import 'package:fitrix/features/home/presentation/screens/all_records_screen.dart';
import 'package:fitrix/features/home/presentation/screens/trainer_home_screen.dart';
import 'package:fitrix/features/home/presentation/screens/user_home_screen.dart';
import 'package:fitrix/features/home/presentation/widgets/custom_exercise_widgets/select_section_screen.dart';
import 'package:fitrix/features/host/presentation/screens/trainer_host_screen.dart';
import 'package:fitrix/features/host/presentation/screens/user_host_screen.dart';
import 'package:fitrix/features/notifications/data/models/notification_model.dart';
import 'package:fitrix/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:fitrix/features/notifications/presentation/screens/notification_details_screen.dart';
import 'package:fitrix/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:fitrix/features/profile/presentation/screens/about_screen.dart';
import 'package:fitrix/features/profile/presentation/screens/change_password_screen.dart';
import 'package:fitrix/features/profile/presentation/screens/contact_support_screen.dart';
import 'package:fitrix/features/profile/presentation/screens/privacy_policy_screen.dart';
import 'package:fitrix/features/profile/presentation/screens/terms_conditions_screen.dart';
import 'package:fitrix/features/profile/presentation/screens/update_profile.dart';
import 'package:fitrix/features/trainer/data/models/trainee_data.dart';
import 'package:fitrix/features/trainer/presentation/screens/create_workout_for_client_screen.dart';
import 'package:fitrix/features/trainer/presentation/screens/trainee_details_screen.dart';
import 'package:fitrix/features/trainer/presentation/screens/trainer_clients_screen.dart';
import 'package:fitrix/features/trainer_requests/presentation/screens/trainer_requests_screen.dart';
import 'package:fitrix/features/user_requests/presentation/user_requests_screen.dart';
import 'package:fitrix/features/workout/presentation/cubit/workouts_cubit.dart';
import 'package:fitrix/features/workout/presentation/screens/workout_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'export_routes.dart';

class AppRouter {
  T? _readArg<T>(RouteSettings settings) =>
      settings.arguments is T ? settings.arguments as T : null;

  MaterialPageRoute<void> _page(Widget child) =>
      MaterialPageRoute<void>(builder: (_) => child);

  Route generateRoute(RouteSettings settings) {
    final screen = _buildPrimaryRoute(settings.name);
    if (screen != null) {
      return PageTransitions.slideWithLocale(screen, settings: settings);
    }
    return _buildFeatureRoute(settings);
  }

  Widget? _buildPrimaryRoute(String? name) => switch (name) {
    Routes.splashScreen => const SplashScreen(),
    Routes.loginScreen => const LoginScreen(),
    Routes.registerScreen => const RegisterScreen(),
    Routes.forgotPasswordScreen => const ForgotPasswordScreen(),
    Routes.completeProfileScreen => const CompleteProfileScreen(),
    Routes.userHostScreen => const UserHostScreen(),
    Routes.trainerHostScreen => const TrainerHostScreen(),
    Routes.userHomeScreen => const UserHomeScreen(),
    Routes.trainerHomeScreen => const TrainerHomeScreen(),
    _ => null,
  };

  Route _buildFeatureRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.sectionExercises:
        return _buildSectionExercisesRoute(settings);
      case Routes.exerciseDetails:
        final exercise = _readArg<ExerciseModel>(settings);
        return _page(
          exercise == null
              ? const ErrorScreen()
              : ExerciseDetailsScreen(exercise: exercise),
        );
      case Routes.customExercises:
        return _page(
          BlocProvider(
            create: (_) => di.get<CustomExercisesCubit>(),
            child: const CustomExercisesScreen(),
          ),
        );
      case Routes.selectSection:
        return _page(
          BlocProvider(
            create: (_) => di<SectionsCubit>(),
            child: const SelectSectionScreen(),
          ),
        );
      case Routes.createCustomExercise:
        final sectionId = _readArg<String>(settings);
        return _page(
          sectionId == null
              ? const ErrorScreen()
              : BlocProvider(
                  create: (_) => di.get<CustomExercisesCubit>(),
                  child: CreateCustomExerciseScreen(sectionId: sectionId),
                ),
        );
      case Routes.privacyPolicyScreen:
        return _page(const PrivacyPolicyScreen());
      case Routes.termsConditionsScreen:
        return _page(const TermsConditionsScreen());
      case Routes.contactSupportScreen:
        return _page(const ContactSupportScreen());
      case Routes.aboutScreen:
        return _page(const AboutScreen());
      case Routes.updateProfileScreen:
        return _page(const UpdateProfileScreen());
      case Routes.workoutDetails:
        final workoutId = _readArg<String>(settings);
        return _page(
          workoutId == null
              ? const ErrorScreen()
              : WorkoutDetailsScreen(workoutId: workoutId),
        );
      case Routes.allRecords:
        return _page(const AllRecordsScreen());
      case Routes.changePassword:
        return _page(const ChangePasswordScreen());
      case Routes.exerciseProgress:
        final exercise = _readArg<ExerciseModel>(settings);
        return _page(
          exercise == null
              ? const ErrorScreen()
              : ExerciseProgressScreen(exercise: exercise),
        );
      case Routes.notifications:
        return _page(
          BlocProvider.value(
            value: di<NotificationsCubit>(),
            child: const NotificationsScreen(),
          ),
        );
      case Routes.notificationDetails:
        final notification = _readArg<NotificationModel>(settings);
        return _page(
          notification == null
              ? const ErrorScreen()
              : BlocProvider.value(
                  value: di<NotificationsCubit>(),
                  child: NotificationDetailsScreen(notification: notification),
                ),
        );
      case Routes.userRequests:
        return _page(const UserRequestsScreen());
      case Routes.trainerRequests:
        return _page(const TrainerRequestsScreen());
      case Routes.trainerClients:
        return _page(const TrainerClientsScreen());
      case Routes.traineeDetails:
        final trainee = _readArg<TraineeData>(settings);
        return _page(
          trainee == null
              ? const ErrorScreen()
              : TraineeDetailsScreen(trainee: trainee),
        );
      case Routes.createWorkoutForClient:
        final trainee = _readArg<TraineeData>(settings);
        return _page(
          trainee == null
              ? const ErrorScreen()
              : CreateWorkoutForClientScreen(trainee: trainee),
        );
      case Routes.conversations:
        return _page(const ConversationsScreen());
      case Routes.chat:
        final args = _readArg<Map<String, dynamic>>(settings);
        final conversationId = args?['conversationId'] as String?;
        final otherUserId = args?['otherUserId'] as String?;
        final otherUserName = args?['otherUserName'] as String?;
        if (conversationId == null ||
            otherUserId == null ||
            otherUserName == null) {
          return _page(const ErrorScreen());
        }
        return _page(
          ChatScreen(
            conversationId: conversationId,
            otherUserId: otherUserId,
            otherUserName: otherUserName,
          ),
        );
      default:
        return PageTransitions.slideWithLocale(
          const ErrorScreen(),
          settings: settings,
        );
    }
  }

  Route _buildSectionExercisesRoute(RouteSettings settings) {
    final args = settings.arguments;
    if (args is Map<String, dynamic>) {
      final section = args['section'];
      if (section == null) return _page(const ErrorScreen());
      final workoutId = args['workoutId'] as String?;
      final workoutsCubit = args['workoutsCubit'] as WorkoutsCubit?;
      return _page(
        MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => di.get<ExercisesCubit>()),
            if (workoutsCubit != null) BlocProvider.value(value: workoutsCubit),
          ],
          child: SectionExercisesScreen(
            sectionId: section.id,
            sectionName: section.name,
            workoutId: workoutId,
          ),
        ),
      );
    }
    if (args == null) return _page(const ErrorScreen());
    final dynamic section = args;
    try {
      return _page(
        BlocProvider(
          create: (_) => di.get<ExercisesCubit>(),
          child: SectionExercisesScreen(
            sectionId: section.id,
            sectionName: section.name,
          ),
        ),
      );
    } catch (_) {
      return _page(const ErrorScreen());
    }
  }
}
