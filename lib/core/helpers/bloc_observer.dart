import 'package:flutter_bloc/flutter_bloc.dart';
import '../common_ui/widgets/app_logger.dart';

class MyBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    AppLogger.d('Bloc created: ${bloc.runtimeType}');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    AppLogger.d(
      'Bloc change: ${bloc.runtimeType} '
      '(${change.currentState.runtimeType} -> ${change.nextState.runtimeType})',
    );
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    AppLogger.e(
      'Bloc error: ${bloc.runtimeType}',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase bloc) {
    AppLogger.d('Bloc closed: ${bloc.runtimeType}');
    super.onClose(bloc);
  }
}
