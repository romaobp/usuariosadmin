import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../services/supabase_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthInitial()) {
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    final session = SupabaseService.client.auth.currentSession;
    if (session != null) {
      emit(AuthAuthenticated(email: session.user.email ?? ''));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final response = await SupabaseService.client.auth.signInWithPassword(
        email: event.email,
        password: event.password,
      );
      if (response.user != null) {
        emit(AuthAuthenticated(email: response.user!.email ?? ''));
      } else {
        emit(const AuthError(message: 'Credenciales inválidas.'));
      }
    } catch (e) {
      emit(AuthError(message: _parseError(e)));
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await SupabaseService.client.auth.signOut();
    emit(const AuthUnauthenticated());
  }

  String _parseError(Object e) {
    final msg = e.toString();
    if (msg.contains('Invalid login credentials') ||
        msg.contains('invalid_credentials')) {
      return 'Correo o contraseña incorrectos.';
    }
    if (msg.contains('Email not confirmed') ||
        msg.contains('email_not_confirmed')) {
      return 'El correo no ha sido confirmado. Revisa tu bandeja de entrada.';
    }
    if (msg.contains('User not found') || msg.contains('user_not_found')) {
      return 'No existe una cuenta con ese correo.';
    }
    if (msg.contains('too many requests') || msg.contains('over_email_send_rate_limit')) {
      return 'Demasiados intentos. Espera unos minutos.';
    }
    if (msg.contains('network') || msg.contains('SocketException')) {
      return 'Sin conexión a internet. Verifica tu red.';
    }
    // Show raw message in debug to help diagnose
    assert(() {
      // ignore: avoid_print
      print('[AuthBloc] Login error: $e');
      return true;
    }());
    return 'Error al iniciar sesión. Intenta de nuevo.';
  }
}
