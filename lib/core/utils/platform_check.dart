/// Devuelve true solo en Android (para retrasar el primer frame y evitar congelados).
/// En web no existe dart:io, por eso usamos import condicional.
export 'platform_check_stub.dart' if (dart.library.io) 'platform_check_io.dart';
