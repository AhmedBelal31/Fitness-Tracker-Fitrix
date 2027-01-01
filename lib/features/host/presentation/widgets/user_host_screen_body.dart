import 'package:flutter/material.dart';
import '../../../../core/services/sound_service.dart';
import '../../../home/presentation/screens/user_home_screen.dart';
import '../../../profile/presentation/screens/user_profile_screen.dart';
import '../../../progress/presentation/screens/user_progress_screen.dart';
import '../../../workout/presentation/screens/user_workouts_screen.dart';
import 'user_host/morning_greeting_audio.dart';
import 'user_host/user_host_bottom_nav.dart';

class UserHostScreenBody extends StatefulWidget {
  const UserHostScreenBody({super.key});

  @override
  State<UserHostScreenBody> createState() => _UserHostScreenBodyState();
}

class _UserHostScreenBodyState extends State<UserHostScreenBody>
    with WidgetsBindingObserver {
  int _currentIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const UserHomeScreen(),
      const UserWorkoutsScreen(),
      UserProgressScreen(isVisible: () => _currentIndex == 2),
      const UserProfileScreen(),
    ];
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => playMorningGreetingAudio(),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      SoundService.instance.stopSound();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: _screens[_currentIndex],
      bottomNavigationBar: UserHostBottomNav(
        currentIndex: _currentIndex,
        onTabChange: (index) {
          if (_currentIndex == 0 && index != 0) {
            SoundService.instance.stopSound();
          }
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
