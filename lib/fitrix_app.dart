import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/di/get_it.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';
import 'core/theming/app_theme.dart';
import 'core/theming/cubit/theme_cubit.dart';
import 'core/theming/cubit/theme_state.dart';
import 'features/notifications/presentation/cubit/notifications_cubit.dart';
import 'features/profile/presentation/cubits/localization/locale_cubit/locale_cubit.dart';
import 'features/profile/presentation/cubits/localization/locale_cubit/locale_state.dart';
import 'features/workout/presentation/cubit/workouts_cubit.dart';
import 'generated/l10n.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

ThemeMode resolveThemeMode(AppThemeMode appThemeMode) => switch (appThemeMode) {
  AppThemeMode.light => ThemeMode.light,
  AppThemeMode.dark => ThemeMode.dark,
  AppThemeMode.system => ThemeMode.system,
};

class FitrixApp extends StatelessWidget {
  final AppRouter appRouter;

  const FitrixApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
        BlocProvider<LocaleCubit>(create: (_) => LocaleCubit()),
        BlocProvider(create: (_) => di.get<WorkoutsCubit>()),
        BlocProvider(create: (_) => di.get<NotificationsCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<LocaleCubit, LocaleState>(
            builder: (context, localeState) {
              final currentLocale = localeState.locale;
              return ScreenUtilInit(
                designSize: const Size(412, 917),
                minTextAdapt: true,
                splitScreenMode: true,
                child: MaterialApp(
                  navigatorKey: navigatorKey,
                  scaffoldMessengerKey: messengerKey,
                  title: 'FitrixApp',
                  theme: AppTheme.getLightTheme(currentLocale),
                  darkTheme: AppTheme.getDarkTheme(
                    currentLocale,
                    variant: themeState.darkThemeVariant,
                  ),
                  themeMode: resolveThemeMode(themeState.appThemeMode),
                  locale: currentLocale,
                  localizationsDelegates: const [
                    S.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  supportedLocales: S.delegate.supportedLocales,
                  debugShowCheckedModeBanner: false,
                  onGenerateRoute: appRouter.generateRoute,
                  initialRoute: Routes.splashScreen,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
