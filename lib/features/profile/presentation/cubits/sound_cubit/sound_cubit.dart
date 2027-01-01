import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../../core/services/sound_service.dart';
import 'sound_state.dart';

class SoundCubit extends Cubit<SoundState> with SafeEmitMixin<SoundState> {
  final SoundService _soundService;

  SoundCubit(this._soundService) : super(SoundInitial()) {
    loadSoundSettings();
  }

  Future<void> loadSoundSettings() async {
    try {
      safeEmit(SoundLoading());
      final isEnabled = _soundService.isSoundEnabled;
      safeEmit(SoundLoaded(isEnabled: isEnabled));
    } catch (_) {
      safeEmit(const SoundError('Failed to load sound settings'));
    }
  }

  Future<bool> toggleSound(bool currentValue) async {
    try {
      safeEmit(SoundLoading());
      final newValue = !currentValue;

      await Future.wait([
        _soundService.setSoundEnabled(newValue),
        Future<void>.delayed(const Duration(milliseconds: 600)),
      ]);
      if (isClosed) return newValue;

      safeEmit(SoundLoaded(isEnabled: newValue));
      return newValue;
    } catch (_) {
      safeEmit(const SoundError('Failed to toggle sound'));
      if (!isClosed) await loadSoundSettings();
      return currentValue;
    }
  }
}
