part of 'user_bloc.dart';

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {
  const UserInitial();
}

class UserLoading extends UserState {
  const UserLoading();
}

class UserCreateSuccess extends UserState {
  final UsuarioModel usuario;

  const UserCreateSuccess({required this.usuario});

  @override
  List<Object?> get props => [usuario];
}

class UserListLoaded extends UserState {
  final List<UsuarioModel> usuarios;

  const UserListLoaded({required this.usuarios});

  @override
  List<Object?> get props => [usuarios];
}

class UserToggleSuccess extends UserState {
  final List<UsuarioModel> usuarios;

  const UserToggleSuccess({required this.usuarios});

  @override
  List<Object?> get props => [usuarios];
}

class UserError extends UserState {
  final String message;

  const UserError({required this.message});

  @override
  List<Object?> get props => [message];
}
