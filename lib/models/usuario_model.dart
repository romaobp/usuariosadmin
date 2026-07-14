import 'package:equatable/equatable.dart';

class UsuarioModel extends Equatable {
  final int? id;
  final DateTime? createdAt;
  final String nombre;
  final String? correo;
  final String? usuario; // UUID from auth.users
  final int? telefono;
  final String? contrasena;
  final bool? activo;
  final String? rol;
  final double? politicas;

  const UsuarioModel({
    this.id,
    this.createdAt,
    required this.nombre,
    this.correo,
    this.usuario,
    this.telefono,
    this.contrasena,
    this.activo,
    this.rol,
    this.politicas,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      id: json['id'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      nombre: json['nombre'] as String? ?? '',
      correo: json['correo'] as String?,
      usuario: json['usuario'] as String?,
      telefono: json['telefono'] != null
          ? (json['telefono'] as num).toInt()
          : null,
      contrasena: json['contraseña'] as String?,
      activo: json['activo'] as bool?,
      rol: json['rol'] as String?,
      politicas: json['politicas'] != null
          ? (json['politicas'] as num).toDouble()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nombre': nombre,
      if (correo != null) 'correo': correo,
      if (usuario != null) 'usuario': usuario,
      if (telefono != null) 'telefono': telefono,
      if (contrasena != null) 'contraseña': contrasena,
      if (activo != null) 'activo': activo,
      if (rol != null) 'rol': rol,
      if (politicas != null) 'politicas': politicas,
    };
  }

  UsuarioModel copyWith({
    int? id,
    DateTime? createdAt,
    String? nombre,
    String? correo,
    String? usuario,
    int? telefono,
    String? contrasena,
    bool? activo,
    String? rol,
    double? politicas,
  }) {
    return UsuarioModel(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      nombre: nombre ?? this.nombre,
      correo: correo ?? this.correo,
      usuario: usuario ?? this.usuario,
      telefono: telefono ?? this.telefono,
      contrasena: contrasena ?? this.contrasena,
      activo: activo ?? this.activo,
      rol: rol ?? this.rol,
      politicas: politicas ?? this.politicas,
    );
  }

  @override
  List<Object?> get props => [
        id,
        createdAt,
        nombre,
        correo,
        usuario,
        telefono,
        contrasena,
        activo,
        rol,
        politicas,
      ];
}
