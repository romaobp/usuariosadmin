import '../models/usuario_model.dart';
import '../services/supabase_service.dart';
import '../services/admin_api_service.dart';

class UserRepository {
  final AdminApiService _adminApiService;

  UserRepository({AdminApiService? adminApiService})
      : _adminApiService = adminApiService ?? AdminApiService();

  static const String _table = 'usuario';

  /// Creates a user in auth.users (step 1) then inserts into public.usuario (step 2).
  Future<UsuarioModel> createUser({
    required String nombre,
    required String correo,
    required String password,
    int? telefono,
    String? rol,
    double? politicas,
    bool activo = true,
  }) async {
    // Step 1: create in auth.users
    final uuid = await _adminApiService.createAuthUser(
      email: correo,
      password: password,
    );

    // Step 2: insert into public.usuario
    final payload = {
      'nombre': nombre,
      'correo': correo,
      'usuario': uuid,
      'telefono': telefono,
      'contraseña': password,
      'activo': activo,
      'rol': rol,
      'politicas': politicas,
    }..removeWhere((_, v) => v == null);

    final response = await SupabaseService.client
        .from(_table)
        .insert(payload)
        .select()
        .single();

    return UsuarioModel.fromJson(response);
  }

  /// Fetches all records from public.usuario ordered by id descending.
  Future<List<UsuarioModel>> getUsers() async {
    final response = await SupabaseService.client
        .from(_table)
        .select()
        .order('id', ascending: false);

    return (response as List<dynamic>)
        .map((e) => UsuarioModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Toggles the "activo" field for a given user id.
  Future<UsuarioModel> toggleActivo({
    required int id,
    required bool activo,
  }) async {
    final response = await SupabaseService.client
        .from(_table)
        .update({'activo': activo})
        .eq('id', id)
        .select()
        .single();

    return UsuarioModel.fromJson(response);
  }
}
