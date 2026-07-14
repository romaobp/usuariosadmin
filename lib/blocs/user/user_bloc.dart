import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/usuario_model.dart';
import '../../repositories/user_repository.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _userRepository;

  // Local cache for the list so toggle updates are reflected immediately
  List<UsuarioModel> _cachedUsers = [];

  UserBloc({UserRepository? userRepository})
      : _userRepository = userRepository ?? UserRepository(),
        super(const UserInitial()) {
    on<UserCreateRequested>(_onCreateRequested);
    on<UserListRequested>(_onListRequested);
    on<UserToggleActivo>(_onToggleActivo);
    on<UserResetState>(_onResetState);
  }

  Future<void> _onCreateRequested(
    UserCreateRequested event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      final usuario = await _userRepository.createUser(
        nombre: event.nombre,
        correo: event.correo,
        password: event.password,
        telefono: event.telefono,
        rol: event.rol,
        politicas: event.politicas,
        activo: event.activo,
      );
      emit(UserCreateSuccess(usuario: usuario));
    } catch (e) {
      emit(UserError(message: _parseError(e)));
    }
  }

  Future<void> _onListRequested(
    UserListRequested event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      final users = await _userRepository.getUsers();
      _cachedUsers = users;
      emit(UserListLoaded(usuarios: users));
    } catch (e) {
      emit(UserError(message: _parseError(e)));
    }
  }

  Future<void> _onToggleActivo(
    UserToggleActivo event,
    Emitter<UserState> emit,
  ) async {
    try {
      final updated = await _userRepository.toggleActivo(
        id: event.id,
        activo: event.activo,
      );
      _cachedUsers = _cachedUsers
          .map((u) => u.id == event.id ? updated : u)
          .toList();
      emit(UserListLoaded(usuarios: List.from(_cachedUsers)));
    } catch (e) {
      // Re-emit the list without the change on error
      emit(UserListLoaded(usuarios: List.from(_cachedUsers)));
      emit(UserError(message: _parseError(e)));
    }
  }

  void _onResetState(UserResetState event, Emitter<UserState> emit) {
    emit(const UserInitial());
  }

  String _parseError(Object e) {
    final msg = e.toString();
    if (msg.contains('duplicate key') || msg.contains('already registered')) {
      return 'El correo ya está registrado.';
    }
    if (msg.contains('violates')) {
      return 'Error de validación en la base de datos.';
    }
    // Strip "Exception: " prefix for cleaner display
    if (msg.startsWith('Exception: ')) {
      return msg.replaceFirst('Exception: ', '');
    }
    return 'Ocurrió un error inesperado.';
  }
}
