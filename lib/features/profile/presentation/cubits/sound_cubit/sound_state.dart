import 'package:equatable/equatable.dart';

abstract class SoundState extends Equatable {
  const SoundState();

  @override
  List<Object?> get props => [];
}

class SoundInitial extends SoundState {}

class SoundLoading extends SoundState {}

class SoundLoaded extends SoundState {
  final bool isEnabled;

  const SoundLoaded({required this.isEnabled});

  @override
  List<Object?> get props => [isEnabled];
}

class SoundError extends SoundState {
  final String message;

  const SoundError(this.message);

  @override
  List<Object?> get props => [message];
}
