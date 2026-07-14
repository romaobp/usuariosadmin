part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class UserCreateRequested extends UserEvent {
  final String nombre;
  final String correo;
  final String password;
  final int? telefono;
  final String? rol;
  final double? politicas;
  final bool activo;

  const UserCreateRequested({
    required this.nombre,
    required this.correo,
    required this.password,
    this.telefono,
    this.rol,
    this.politicas,
    this.activo = true,
  });

  @override
  List<Object?> get props => [nombre, correo, password, telefono, rol, politicas, activo];
}

class UserListRequested extends UserEvent {
  const UserListRequested();
}

class UserToggleActivo extends UserEvent {
  final int id;
  final bool activo;

  const UserToggleActivo({required this.id, required this.activo});

  @override
  List<Object?> get props => [id, activo];
}

class UserResetState extends UserEvent {
  const UserResetState();
}
