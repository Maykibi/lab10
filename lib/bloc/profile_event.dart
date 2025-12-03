import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfile extends ProfileEvent {
  final int id;

  const LoadProfile(this.id);

  @override
  List<Object?> get props => [id];
}
